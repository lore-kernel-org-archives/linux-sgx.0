Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230053;
	b=zev0ArvvMHpooNRp12QTU/DtkwYpPQzIJ2iOz2OfJh2fs1cDhTkkr+eESzf6B9Lt2moG
	 Xt5bmjLsFIurCO2rX73k1rbPynPq8FSoljv92FvRsf24323KdhJPOZ3kkb2xA9QH2WhKL
	 zWvyKM98KkuToTq4/Bi3m3HoxHBSDgkwJ0Oo2hOIgSyTHd2Eso399M/98Y09PVFbU2zZ/
	 2gDQTZkBdVTKQO9T7/06K/Cvd90W87rI+q5nfpZVLEgg2Ybfcfm4Ej7YxWEpyRkKVcXOs
	 zLWzG9zxmrcuNoFiUoSQRIrCcmv3XL0xXaqf0MklTOAY9XF+L5m65Xw4esNgGT175sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230053;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pW3zjbmGXlzeMxGZpDFoTsqL/ZFwduuCstdLh41G944=;
	b=M2XopBeBvpfB4JN4iEYVITp+93ZU/Q0BYdq9qxGh+bNq2AFdaeHAY4XsW7u25ZrApISl
	 J5dffzzixt3CiJfogL2IrWGlGsb1iLvv+0dgGIFIYWHzJmwsm+/moCu6GvvV2Sb9bSGex
	 r6HtNUeB7gEh6/svmfjVGud4c9WV/k3GbZ51PRxxL96oOS7YzGCNgperk97V5vXX8tSaA
	 KfeO9jqqd8Xhnj+g4bcyZG1n6nrMc+qI1rqd3O8P4sa97StACPHGIe3f5NeKa2uGkybe8
	 BcD9mPre5EvCX/a4aKEj4G0mhlmjSUHbFJgnvxTdXqoq7X7aoIDuMDurrzL1dMThVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sE7W745C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4F760A2603;
	Wed,  2 Dec 2026 16:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=sE7W745C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A281F0093B;
	Wed,  2 Dec 2026 16:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796230053;
	bh=pW3zjbmGXlzeMxGZpDFoTsqL/ZFwduuCstdLh41G944=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=sE7W745CVgPwUJstspQs7qODnN50kFcj+rjTLBAUGIDQZIdYhVrbKPqnF+n8nAji4
	 /xQpEFQMaWPRnqpHh2aXk6c1oID5+qgU86XKV37QsYZtqdu4Z+3yVfG/tBdxpi/hfr
	 f4u5Yr+bBjy30Bv8tZ5Ochlwv0wjTmZISXJzBLKg=
Date: Wed, 2 Dec 2026 08:47:30 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>, Juergen Gross <jgross@suse.com>,
 Stefano Stabellini <sstabellini@kernel.org>, Oleksandr Tyshchenko
 <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)"
 <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang
 Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, Dexuan Cui
 <decui@microsoft.com>, "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen
 <jarkko@kernel.org>, Dave Hansen <dave.hansen@linux.intel.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Jan Kara
 <jack@suse.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej
 =?UTF-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, Joel Stanley
 <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen
 <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, Sumit
 Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran
 <richardcochran@gmail.com>, David Woodhouse <dwmw2@infradead.org>, Andrew
 Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org,
 linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, linux-hyperv@vger.kernel.org,
 virtualization@lists.linux.dev, linux-sgx@vger.kernel.org,
 selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org,
 op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org,
 linux-mm@kvack.org
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
Message-Id: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <axAEv-44Uw5tOsBE@gremlin>
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
	<20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
	<CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
	<axAEv-44Uw5tOsBE@gremlin>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-sgx@vger.kernel.org
List-Id: <linux-sgx.vger.kernel.org>
List-Post: <mailto:linux-sgx@vger.kernel.org>
List-Help: <mailto:linux-sgx+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sgx+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sgx+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sgx+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > On Tue, Nov 24, 2026 at 9:04 AM Lorenzo Stoakes (ARM) <ljs@kernel.org> wrote:
> > >
> > > Move from the deprecated mmap hook to the new mmap_prepare hook for the
> > > policy and status files.
> > >
> > > The policy file only sets VMA flags and operations. The status file remaps
> > > a single page, so use the PFN remap mmap action to do so.
> > >
> > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > ---
> > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > >  1 file changed, 11 insertions(+), 13 deletions(-)
> >
> > Similar to the vma_flags_t patch, I didn't see this get picked up so I
> > just merged it into the selinux/dev branch.  If you are merging this
> > via another route let me know so I can drop it.
> 
> Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop it so
> you can keep this in your tree?
> 
> Andrew?

Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
merged into selinux/dev".

- assumes that the patches weren't dependent on other things in that
  series

- assumes that Paul doesn't lose the patch ;) Not a very trusting
  soul, sorry.

Traditionally when this happens I hang on to the mm.git copy until broonie
says "duplicate!", just to make sure it's safe.  I'll come up with a
less disruptive way of doing this check-it-didnt-get-lost thing.
