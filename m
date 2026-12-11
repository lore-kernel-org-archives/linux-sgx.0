Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971636;
	b=PnvzChdhsVHBm/DBRRxyDz3NT2khProgA07RXY6hZAkaL2bpukC+Xfw9lHdzr4TJQyfd
	 0HnmdoOnnQIRncEUVVk1FWftomix7GyH8x9zuWBst9u7ewoe/9Xs9FjJgsXrDVuFBiUUu
	 mmwEo9O1LLpzA8zQPOc3OYypc4YWyT7u43sj3zjOW+UGTvJtWmtCIjJUsnQRhumbvXz7p
	 ZPQAutxg/bohltuZ3lEx8JR17z526g6Sw4Jo/3XNIIDk8vmaAEabdepj8FEUv0V09ihL/
	 uJWZGKgPtfwtdZ58mZcm55FmXgcGyTLSDqhPkiFGxQxTHI/PN0g05X2dkdt4M02GlmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
	b=BgIQ6lVAj6rPjkLG3DVoGQV/o3XuiMwuFX12eC63X4ibm7ckzkki1kbsSJng4gpnd6RO
	 ASSSJzKNm0/H0v8B4IDTyyTeb8fo9tAUb2vIq3Sca4/zfFeTT2Ba6qs2ybCkYKHN8WPxa
	 sQE5Lb3QgtXqh7S34owUlp0QSSnvjlJCAfOJVwxO+B2rXbaO+xAAK9q9/H+82aYbIinHo
	 r41qlvLM5b+hFZsyv1hDuIe8m5vtFiPQdXuMe13AKuJpJ9sNwF9/yKdHUjzLUezJyP+p6
	 GKs/prwiG5ma7hegca8/pib2KitdU26NFsApcJCygTrN8yzzopJdkY3LcaD4Hesaldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RsoGH29H;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65347606A31D
	for <linux-sgx@vger.kernel.org>; Fri, 11 Dec 2026 06:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65347606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RsoGH29H
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso2986497b3.2
        for <linux-sgx@vger.kernel.org>; Thu, 10 Dec 2026 22:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796971635; x=1797576435; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
        b=RsoGH29HAhZZCIO5vcYYlSAFbUAiiYvsB78h4tSbXLVdUof6IlPC6FHKkNW7pplNRE
         ZQU7kPoFYInxoK7w7MPIRQBnM63Yw+dXIiK5nDTIs79giRWWP3z6RrEwltFHmUDmN9I+
         U5GOUDcdHdAbbP0OS5kGx84VyZ/g8aP/lTC5E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971635; x=1797576435;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qvy/R5w8zmddfRdjO4OGKUCixFH7Gfa7BU3bZuLdDYg=;
        b=txC3uobrrgCdWWqvizZKTbGrE+n7q87ybtqwemST2guvFnrVj7LcRQOJgSQ3U5UUN4
         iMYGq2Iz30V2Yr/c09Mdmynq/9kQaa24ejDydqxnvraUN0oRtU74d4t69zMFkcsUIXmH
         k44+sY5SZZ2n+Nlza/bcSI+4A/fgKSWNKYGCzlJNqOqIzCx2XnADUpLfxHPSfUe3MXtq
         JxH1tidSnIjGVBdhLuM+6F0cJc/qkxojCkgwWQdCLJbl+GhZropZ7Of848nBjVJHMY/r
         GtB2fURBJih9HxUjU+jpIt6ve1VWRvR+zLS9C5OdFn5tNZuEREfOJAmaM28qUwj6Q2dH
         Rv8Q==
X-Forwarded-Encrypted: i=1; AL+hErEh0nSMWjfTd+SzEgsuj0DUnuS7Ls/G9EinGUOw/0XP3WkQadhLodEaBveQUQa/C3lCo58ErkxTwzI=@vger.kernel.org
X-Gm-Message-State: APuU4Z95SZ8Sw/gZjk6gvhxTWRtrXbPkYLBBUBjnUxZPy8HhRIMEgZ6T
	h1XcCTowpo3mrn3wSptgYQf7A+56P/6RRpYS16kZjrYBjdbLNFKEmOiLZGclCrJkRew=
X-Gm-Gg: AZFdTZfQ+qmYXBAuPvMKRKAulu+f1pA5QTyhtfrw0RgaAnKJT1/kqtXW7Cxr2TyJje4
	PZdzpcaoYsYzIPEOSKS07CSoFtXuglWK8hXjFMINtZeS3Ok1QhFhN9v2Jy30IU5tlVHgCLCILPW
	gJ37e7TXIhRMgbvO3xsceR+vRoVfHeZkLxJKNo3AfjBgaSAsjnjDCDLnNNSSnt9SJL+dYwejLNo
	rIrr0iNaJT2Sjb+GfB5a7HZhyfIxHuPm/0ZNk/lPSDL9MPtwkY9wuRH0w1tYpLX1rmKRt42+aRh
	FEWX1/jyKV40wepF/lDM+nE7z7eMuFrZ1Tmeuoplc5Rz4AbNVw/RAF/tDGTynKnr1MHo7+gGejj
	2wdtEZTLXkbI2lqLUL+vjhiNOwZbTkXzjwHPInLSfCbKvYd4pyEImW31cAGC4MolX5VqqvbAd6M
	VhDePg9Ua5lbisKgmDsWO9LviMvzDpRT2stl/pODPCzbKhpmRqy42QdazG2OnrU+pGDcJvrVgSl
	v4rcQWJ/lCf287D3Q2GH4vi7vh4seWlESJUjcZHYd+ZvUKPmzcpMy2Lq98fQC65jQFmvGshkn3u
	sG8XZWup6s1pFrxiicqlqiRSvp7hYD6nRiO1q6bz8MvqeUFSehEt+sSSsi8eFkXmlBSvB6ZSc8z
	hc4RVTML04y5ekoV0qke1UmkvZx1HCvMw/EGA5U31jhrJIwwWxGCk/e8ixwZgN05mIdZiz+xfT7
	FKaz19ObO0V4XJZS9IoQ4viHAwtMDt0kRsUX84Lk2/j4b7xOKFcj9dmU4MHuv3+kteGsqgsYoOl
	6CXMwZ+GYv/KQ8pQNw8
X-Received: by 2002:a05:690c:dc8:b0:8b3:527b:d18f with SMTP id 00721157ae682-8b75ea81a88mr10012207b3.11.1796971635287;
        Thu, 10 Dec 2026 22:47:15 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff50sm6834687b3.4.2026.12.10.22.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:47:13 -0800 (PST)
Date: Fri, 11 Dec 2026 01:47:10 -0500
Message-ID: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
To: Jarkko Sakkinen <jarkko@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    x86@kernel.org
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    linux-sgx@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
    linux-mm@kvack.org,
    kernel-team@meta.com
X-Mailing-List: linux-sgx@vger.kernel.org
List-Id: <linux-sgx.vger.kernel.org>
List-Post: <mailto:linux-sgx@vger.kernel.org>
List-Help: <mailto:linux-sgx+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sgx+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sgx+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sgx+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sgx_encl_test_and_clear_young() uses apply_to_page_range() to find the
PTE for one enclave page and tests and clears the Accessed bit from it.

This is pretty wasteful given an enclave page which has been added but
not yet accessed through that mm may not have that yet, so
sgx_reclaimer_age() ends up allocating page tables just to find out that
the page is not young.

apply_to_page_range() is also an interface which we want to unexport and
eventually get rid of, and the page walk API already does everything
which is needed here.

So let's use walk_page_range_vma() instead.

Also while we're here, for a young page the function now returns 1 as
the kernel doc says, it used to return _PAGE_ACCESSED. Callers don't
care, but it seemed worth cleaning up.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
I don't immediately have a machine with SGX easily to hand so to check the
conversion I ran sgx_encl_test_and_clear_young() and sgx_vma_fault() in a
VM against a VMA set up like how sgx_mmap() does it, with an ordinary page
behind it in place of an EPC page. Testing on real SGX definitely
appreciated.

 arch/x86/kernel/cpu/sgx/encl.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/arch/x86/kernel/cpu/sgx/encl.c b/arch/x86/kernel/cpu/sgx/encl.c
index 3f0222d10f6e..38d96e06eb82 100644
--- a/arch/x86/kernel/cpu/sgx/encl.c
+++ b/arch/x86/kernel/cpu/sgx/encl.c
@@ -4,6 +4,7 @@
 #include <linux/lockdep.h>
 #include <linux/mm.h>
 #include <linux/mman.h>
+#include <linux/pagewalk.h>
 #include <linux/shmem_fs.h>
 #include <linux/suspend.h>
 #include <linux/sched/mm.h>
@@ -1109,20 +1110,17 @@ void sgx_encl_put_backing(struct sgx_backing *backing)
 }
 
 static int sgx_encl_test_and_clear_young_cb(pte_t *ptep, unsigned long addr,
-					    void *data)
+					    unsigned long next,
+					    struct mm_walk *walk)
 {
-	pte_t pte;
-	int ret;
-
-	ret = pte_young(*ptep);
-	if (ret) {
-		pte = pte_mkold(*ptep);
-		set_pte_at((struct mm_struct *)data, addr, ptep, pte);
-	}
-
-	return ret;
+	return ptep_test_and_clear_young(walk->vma, addr, ptep);
 }
 
+static const struct mm_walk_ops sgx_encl_test_and_clear_young_ops = {
+	.pte_entry	= sgx_encl_test_and_clear_young_cb,
+	.walk_lock	= PGWALK_RDLOCK,
+};
+
 /**
  * sgx_encl_test_and_clear_young() - Test and reset the accessed bit
  * @mm:		mm_struct that is checked
@@ -1148,8 +1146,8 @@ int sgx_encl_test_and_clear_young(struct mm_struct *mm,
 	if (encl != vma->vm_private_data)
 		return 0;
 
-	ret = apply_to_page_range(vma->vm_mm, addr, PAGE_SIZE,
-				  sgx_encl_test_and_clear_young_cb, vma->vm_mm);
+	ret = walk_page_range_vma(vma, addr, addr + PAGE_SIZE,
+				  &sgx_encl_test_and_clear_young_ops, NULL);
 	if (ret < 0)
 		return 0;
 

base-commit: cee9395acd8043be0644b25c34bfa86623f2b935
-- 
2.56.1

