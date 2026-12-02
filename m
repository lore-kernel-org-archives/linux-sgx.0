Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245471;
	b=g30bGwBieFdGHKVbiUV9LUVOjgwfVccqsfogS2R9XrNWcDtywmhjf9Gh5QFeDjDePw6M
	 An9KDflFUns3WdFQwYvGvPLZXSAzZrltHNf8aqBgK3LqpE5Db3X38CaYw2Gr0lbAWDGmr
	 yZLgseRyTs9NNA8tTdl3+83Hvp+ZxuQytLP5nmWA+n8C/qtJdUIz8/yXc5ntEFiJ+I2iE
	 tPMXCIhs1bYitD01Oojx9ea4E1eXMGzmafha2gsQEnTdPk7j4EUf2cyZJiiGo3zhYw5hj
	 VvP3X4WVNerLy2wigbKC5D+paXsGw0PxPazhf8f0t/Ft4h3P0fehgdle//GOsXlt5XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=35Yhuf3rq+lD8A1gcVV3pbCWWLVIJYfrf9wGpkQ17ccO7wDfKYoSK/uPYc9KqxOoCou9
	 OAB+lHY6GGvSjHOH+4yg8ec06OuDYJHneiKDZurmt4iqHk50xJCYxPKdki76qaaEJmGUc
	 1/jZg/JJaR7jiCZ4mVElDoNh9M2iKUJX+Bn+3Zf7Zad3RsR/WECNG22a9hhgE0cFrb2eU
	 EwDcBjAw+S69NrquPBfWg0/dX9WLZedbcEAeZ4KgSZaBajwNR2D+dxsuEZLQFGQuGqm8M
	 /mZWWmKrDa0PXlMeERc+NIqDyC5AkXwAyOShEDQDo/H+YSdzaMkMol1kvUgJ+HOB4KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 103C4606A6AD
	for <linux-sgx@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 103C4606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so4830711b3a.0
        for <linux-sgx@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=c1ZlUiP6xB3EI26MM0Vzkr8VonZaTX7w80/2rBxtv/lj6CK2Nto4donqLV5eiJeFHL
         OUsdc6dXZUFJIduRXncLIUViW5GrSofSBgvKyN0PTOLISMDrckHv7LhRqQgA2cS4cXi7
         GtMBYZGg9le5EM3euijQFQbpJ310qeyA/gNKPiBVYsqtt23K6feTTcGr1MinLJuLLtwp
         gS/reCfqDW7oN3E6yUlD/rziN4H/nuMzB5rcvTIdvk3fSVL5MRQwvI6aZ4Kp3RwAfHMq
         XmTkwW8MUn+uzrrUVe8p19cO475nLfgQ61u+BjS9rWp2jLORfakUB+4UI9VaAkGUbZss
         ptqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=dI0b/qxq1X2fSq2QjOwJIARCKzAv2LIpoDuxb7MVvb0=;
        b=YGem4hWgdVr72/K7TcKaaprUsuUtcxLgjALingiWZu1EI6raQGvUeHu2rYcDnai1Q0
         fB1B8FhkEMAei+6Yf1ALqTNDSJLwLzVmSek6W5eUOtYbQUrAGHKCX6wNLYPegmwtcHUY
         R7V0zfyjNzISIycI8g4472iSLAuWypxWDQIhpxFwqdhUuU5f9jnQkYwuDx0o2buDh7//
         I6t17Nud9xW/3PAdpsTpL9gZeowk5zrf2fgrNWHdiaA9XI+51oiOI5sUR0ltQqebBuRP
         BkIpTRV+hfOf9keYRWuUDcyCTeRx02deG5pj66BVLy/rxEWkbPGB4HlKvqIPTX7EYIl/
         c5gA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=MwnvL670sKYj373CzZlHMU+G2mb0hnDBc+2fXHx+njQp/AaEWHgMkrtrLliz/xruni
         0/y62eBCaXU2PPWECvvy6g8oO5v8Mx1RtT9GK9fgggnYmCKG6fukcdEbVJIOSbFX3ph3
         CfH3ZXHQtjesrfSzP+kBSQLTreFXq5O0xTTc21JhrUWgY7SvZY77hkdJH/++1IGJyDXU
         BOgXfRW3i8CWxuo3LbpkaHOmUePQxrUiPggbcbA97oURe1k97nlTEfUp+9BhyLbD9djo
         rsXWc0+OHsci/hPZA529XlZ+CcI5yWIFbZYysFaKUFs7SfND5KNnXaqayXKSWQx6NB8a
         Bjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=de2ALN7sxD1KaTEZAcuyE0Vrxwep6VA+pyWEx8MGppMswUN3rIaqS7pNJkfldsELSu
         jQUg8anb/bPDKTzIAxekTzJLlMH+8ofD2x6bi0YVPG7Op6O0G1YSVDLhnE19oCS2STxb
         ExHc3nIIKstSy9JPSBylHyr6H/g3tZ4IrEJZnYjEav0tLu1ZNfdMv5h5MSc8VH3Rir/0
         eyV2nG3i5KiAv4EPvMYDYPJfDljZ24iP9yb7wPBV/N76lgDMzEoeY2Jd8ZVoe100qcQy
         odgGxYBLn8KjY7IzaZaZxqVu9fpLBW6+wJX/7xDvZuUkOCZi2eGbGDHCJSg3pzyGP7e5
         6E0A==
X-Forwarded-Encrypted: i=1; AL+hErG6z7h9oeYljxqqZvh3V/kgrxqvzAGWS9dsopBpADrbLzvRm+f+grgONtFRvZs03oTGOH4D0XGkpf8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/f6iGmuCeEG8us0RGgSAnaciIRPR3TX8VIOlRTrk4C8fAi9byl
	uWBF1C97FSE06ek6VBqK5G3YxczEiohYxqRIK3SMGtD6zNIozBxDEEBj4LsVBiLVGPrM8Lrk8gE
	DeBf+YcGTbuUbTmCCef+CfKYYAaXp4Vn0BrHZqU3Q
X-Gm-Gg: AZFdTZd9h+39Ahcvy7HbROVXnFeQnNA8fo2iExXPlX7N3KPrS2DgyqOSBQxz1nVOrTx
	HN0BQuNVW2LfDFbEmdzd9PHlwY1YiP020lYj7c4dS4BUGFTUEG/IXmuilLMeOdgkLSHb7mWqhFs
	CZ22UUwFrjBYqVW41lhGQO5ImRhJlCvOQ040WslvHy80LCS5mgd1Xf2uTd+LRjoPyzzNm3kJku5
	RqyK1iohL7aIA73O3SASNKXpddOVW8s1Zt9ghOime7bxmV662wXmZoDI6zRxNpnHYPdKKAZpKLi
	r/xdJ4IhwijieK3A2+K4Yk5tH5gQXK2kMHj4n3zFevXzVd4Cwg9qANt6tVdwRqWbTUO8JAOi/Y8
	PNEhfMfIsDolkCUmTa9QK+jfzTIY0L45vRFIuMLPf80jccTqcRoivmNNHAkwt9rxVwiRo
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Mailing-List: linux-sgx@vger.kernel.org
List-Id: <linux-sgx.vger.kernel.org>
List-Post: <mailto:linux-sgx@vger.kernel.org>
List-Help: <mailto:linux-sgx+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sgx+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sgx+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sgx+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
