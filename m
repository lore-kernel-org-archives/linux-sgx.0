Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183612;
	b=fYsFMD7eowZ894ycqEdpP3enro/6UZq4+UvdrqmP6k6WFNeVpfwwGAu/49kqPFSpsLL4
	 buXZIFSlp8W0uKKubcF9+eQISVGnPeITS/LatO2ozgsOMK0qqe3gET8bP8KbNlj1bcDPp
	 DUMzpT78v4CidQA43uY/CsyCqJpYf9vgCB4/7/ONkv5imZhZPErqZ7whGvpRK1bD5tyWL
	 THO8E9BfTYZ+uQFOgX3JV58k5oUsFmFQYBnAhdL8PbXifbjqbKWeBFXXkq7WXeH5r6Xd7
	 xBjhRIqdwDvzD+HHvFcxOgCEwEb5Fl0gPl+kNxxiyMzoDL31tEZP6KYn6VEH19DGekA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=nghdF0ijcDyZlBPGAQFkJhMcnYoQPmKZtgoC7is55uezDASFvW82COojbr/6bVINfy1Z
	 TVsRu+0o7P3rcoWM1sGzadMjQynuX7NDS9kLGArAaghLMIQAVvz1WGHDCSloIFfbq731D
	 Q1c1hjY5JVQKfW00OPVDRFEuCsRwJRC8EsPc5G1jhAZ0/lxKWn2cOjF9VPAOTNVy6bXRo
	 O5M1Oftc2c7+Kf2AjczAQXlttpnap3+yn8wz2Pngna6/7wWWUmgOewu+t3Hf8O+7KzH7+
	 q7cLC1A9WadYYcAZmOR8QpR+JWzyC1CMIgRkCEi6VM1r2aL/8vBY4ao2FUNakj3SnRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85866606A325
	for <linux-sgx@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85866606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5114320a91.0
        for <linux-sgx@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=ofTUrlZkEMQo4ZA8AUzD/mNocKMMlzafUXNgkiML+85xNijoI9UEpVNjYVhn3JBk7r
         PqUl3eUS+I+fe63IMGvog774lM6S5+ZjDDmu6XJBUhpuOtRHtjJNzAUHCBvjVDgdFK7R
         /z+eVH0gFCpQkeVrLbbABegA/KFiMuGtNFKQ6A84AwzB82e0BRWeN8mi7M9wOSzcopSz
         KEbX46lnUi3JYjxtTG4vPRRdFSEaL+ljtTcCfozmvNRI0qccsII8Zff5tR7lcse+RNfw
         +71bdB23rURD1dhUOrwVbDwTpF4UGshiFfLsR5bjgzUrJsTifwX9toEWdZvDvYtVDhFy
         o+ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=yOQv86twqBaVl+UHAbKMFTS9EVb+3TRsZNwFXurrqLY=;
        b=Yyx1MMehndx1I89P949AorQ/FVMFwAAXv2HmD3P1zjk0eDQw0lYapAeARj1Jkvw/sy
         MnVwqLBxBuRLFJXVuiZywBmhdllmD7s74kxLFANdpXK2NM6HCelu7wfwIr1i5nK5pNaX
         IV5HXV1xDJej++lGPsVAEE2j2XB4+RYi1YpKqANN0EXnLBqZKN32mqfl5VFaB0AwKIrU
         jG4tfEMmJb2SvHYKqAkIx0ZJh0RJb9dGK3kyedu+n3yXRSXfcg9MxYKlFJIykDQDPX5a
         X1vQuGao4kziyHsGVqiyGpSLho0XuikFYwQJkFLtbHoE0oDyAN6mn2V8wfcQtf8MXPap
         IMHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=hp5qe3MU17r46AXaGqA7u+Jj/TaThYejct+Ewg8HyfYZlgMzt0xe+D5YG5x8hl6cTz
         Kytx8P6yvmF6vn8M9CASLqKU/qLrhphYFFekETE/VYapkzc5EdVMFHa3uMEs0mCTcrYT
         Zm3TjoQ4Tmh7kzqcX3FYzoBobr3Tn9pUWJ6rOG5PgbafBadLdVpwX9E8rShN3g1FWY5c
         BqBDEtmJhjOv3rBB5mR7vrgYJjsDtIYiAm/pbPzkhqqWZsuXg3l/NI9KnEjHy7VM9RuP
         KNz7nnNz+akXbBrxnq3EnxHP19MXwff7KMmBiua+aPuLC7vGzSij9yHYCjrqZQlq+FVw
         w8Ww==
X-Forwarded-Encrypted: i=1; AL+hErEsBiFXz7oSNBtg8yDBUA7kzK8+23KZa6pSz6rjql8wqj+giDZARL8BOUdEJHNOTjTxf2AEDMXXpy8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+r7wyYHnTMVDxXrBLy60xgVHyelRzBNxNZ/ZjLQZbvXTy+cRnd
	thIhQsuKfCjzI2IOzPu3IxVXjI270Wdq+zA0jJ8Y6t/mTBmIHmp9J1jAe60lWpXTMLQdisdjJfr
	AF5HdXwBTH9QrZJk6Vy3A2rxulu+rrmKZz/DJJG3b
X-Gm-Gg: AZFdTZfp2g0yjtRXJVhAzhRcgts3MBZNjA1+/hQTibNY5akLA8EWQG/GCrzgxoyhGEd
	Yq0R0tjpGGdtJ2I23Dxiyjd2ExwSUGszBRFjz1BPhLo8kr5mM2bW5fEtg3do5JyXPG7KLkMtBJ5
	HLSdaKH5o+ToXdZ+WmvQUoPGHwdR8mGX26nq60RNQZfDwgAcS//WK6o7qohS7o20i1ogYKbQMg6
	kz+nOU7nxVCxB1inKjKH1D5sJrLl2f6bM7BBc/nNUjSPdvOHebRapdoHNZ5UstReTg816Bedhju
	V0bXynzTzD1mrcq2LwCm3xttbR6eNB2i3HppEQHt6/9lrNMoGvTSvYhNKiBWapsw0dwf9XF4trO
	qqJtMfNYSPBrNeZbuhXcbAFV/J7S17Gmym5KQ4RNyKAlK/+cZChOCtgEcwtFzX+u0NxXU
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: linux-sgx@vger.kernel.org
List-Id: <linux-sgx.vger.kernel.org>
List-Post: <mailto:linux-sgx@vger.kernel.org>
List-Help: <mailto:linux-sgx+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sgx+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sgx+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sgx+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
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

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
