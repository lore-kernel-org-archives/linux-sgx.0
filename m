Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067961;
	b=LDDY7pY1ooHlOK4PsOoBQw2eyw/mdB519SoRceW4sggdvkK2AgdSLfuAerJqf8ysr0dA
	 Vmw9AxOHak/C1a96oksuD+0p59yYRlLJwg19QoBlh/8D75uW0mdYfrwb++Q/HbJCqQv65
	 s1wa8CVRGtu3H5LJgYYSrmjC/RCMNP4l6IM2jnaRRoqALYB2TQBxFlpDvWksKNwj24hDN
	 suw+r4BeKPZ9tqtkS+p0+kFqq7l07/TnzUsSnO1R5ndrVUFHakcSEE/PbCqGo9eiG9g7Y
	 dCnjHqzor9wAg87y464wlQ2JIBpsbMAhMG5wFktfJpGEhJCid4+XeLBT5NqBgy/IKEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
	b=Agm0sXwgIQiARbgo87Zc1tS8sGFD+tf0AqsSJXh150WpqeSYOQxAIoCiq0oYNhCdQxVp
	 vUjP3C7AMSAFjFsyYiGR+2thToPbwypLocyc3UWLtnseBSnusCFVgfMrn5yboSq4A74F3
	 oTzjSzDI+6Y1efJRIAbrRe/L8ovsVw9dq2FZh37VfWANjyWCKXGJTaO0WLCgeCEeiqWOe
	 lIkr3lE+CB1IcdrIHR2cAhtXPF/oZ25YgJfKlqnb/n+E8Y8WMAw5Q/SScXNF7OvoqU+wY
	 JVuhcBLEiFgnp5yWP5phnzBPyxnGZbG1UOKN4oXg9cjYR9L4gX5a0o5OXlpr0jpRJ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lJRZiZI3;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C4360A260E
	for <linux-sgx@vger.kernel.org>; Sat, 12 Dec 2026 09:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C4360A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lJRZiZI3
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923b32790c6so19344366d6.3
        for <linux-sgx@vger.kernel.org>; Sat, 12 Dec 2026 01:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797067960; x=1797672760; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
        b=lJRZiZI3+kU+j4JkqYKhWUr+AHn6r1xXBr8C74enlfUjJL2rTAQ0ID4AwryElNLUTy
         FjUy5nqYjfswDxJzMb1MFH5IGPJbAmVFJlO/qbhTXwJZ3INjh41O6hlHFLvnSKjWnED2
         bEoEMmffFfLtfTe7DagcAtIa4l0aOG/MJyzJs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067960; x=1797672760;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JqWXwhtBelbPz7PgkDjX7zfP6zXKFxRdrSwhtwQX67o=;
        b=GQTj4mgWrzEQRVfy4G1e+Y/clzwDddl7+TI3i19nhGZtXUPsnCXGb57r7OCSHFVMRq
         vh2+VaHJkP9S3jLsNEiBRWI/9+xTMc6hmxIqUFZfKFi3a9u5UaqLGfIoHLxOmS+YO53y
         YKjxsOFOCTeHsqRPUEp6VkNw2RNhWh0pHU46ubRXGfyJRJXB2xBUy434cUvk4CeZvtux
         yyITJa6dNl6bT7rjLpg2BZsBW95xmLTHSlBdL6V0j2qyeMgmTUZNAsJCSq5n/QpziT25
         FOoK206Mu/7dlJK8q+ubl15T8S9Q1QgvBJUq8E37Yjg3+O/QU4RmUoqrsjpgS67JUTsa
         LVuA==
X-Forwarded-Encrypted: i=1; AL+hErEvylSlIOnCrSoVP2GGVRGYRUnl7wYfYJzO6eZXoVl3a+82d0eyJB1zByUyeRzyqRAtqxv9CmvBBXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPtryi7YKGYTP2q/ybhel0Xqk3R3YJqhGIUm50NMzzft+2mR2w
	F/R3CVKq2kbmsuNlogijI2EyA0ZGTXkf4V/DEY78xNcvICrZ7AuovP4lmfZ8b7gQkNU=
X-Gm-Gg: AZFdTZeuhfDjKhfBEROw7MQoJaoQrXjlkgUQMC3t5jCWbtl3ZYVOvgOOfn7Ckq6NzYW
	kfCwcaLEfdTwicdFZAn+uMdk2GQrnJeTNakXRHmPGjL6Ht+XWYnvDKSaFeVYqgheqR1+2tbt3ea
	wgHLKKYt/F8Mp4rE1QaOuNAO7bQnXoSom0hsJ1NCDqcu3qs/seKivx7cRq5EduLVRlVY89LuPXb
	iPk5r4BzNd+P6NixO9jpXU8VgR1FSUjis2anmb7sxf9bwDWc86FF+ufWiks2V0HMcC35+l70NrW
	IBwZH6JFiBgCOFlFs1fW2vChvqKzhxhjsKk/pm4WmGpY2PRntPU3mKQwMq87UZKA9oRom+q/oA5
	/E9zxrASY/oCez/Gk51syJjyW2giEeh7CCmJ/Wg0tE1Bpa9kdiaL6qdMSFlkWiDFh6mhbkbRm1t
	XCtOn7Au2mpcb+06JNOVJSy6ZNsRUBElCsmHP2v4CLioNF7IQ5I0PC64YBQNv7qfB1wiTpSLR6z
	PgKS8lt549AXZ9n+OR3oGMW9/AYo0Pvbtelekj/8tkXqs7bzFSV47R3OrKqrKPJ9GdhbQuMMAM2
	dK3rl+yAdv5ZheBMGAahL3p5wn7njbEJlkAVWhL66y/wDBb6Cc2BzJ12lXMe1meSLsuyK58WP4I
	ZaPmroNOZNBC/zdzX7mq/9PhqbBSCQZWtyedxvFW+HG/63BBqV+bVqOMvVmg/9THtvZ7aZNSv6f
	c3ViwzKzHN78ocCpwoWjbObIDd
X-Received: by 2002:a05:6214:5705:b0:921:7e67:bab8 with SMTP id 6a1803df08f44-923f5e1c3e2mr21533086d6.37.1797067959960;
        Sat, 12 Dec 2026 01:32:39 -0800 (PST)
Received: from localhost ([99.196.129.226])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3efcd95sm40907296d6.36.2026.12.12.01.32.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:32:39 -0800 (PST)
Date: Sat, 12 Dec 2026 10:32:21 +0100
From: Chris Down <chris@chrisdown.name>
To: Dave Hansen <dave.hansen@intel.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, linux-sgx@vger.kernel.org,
 linux-kernel@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, linux-mm@kvack.org,
 kernel-team@meta.com
Subject: Re: [PATCH] x86/sgx: use the page walk API in
 sgx_encl_test_and_clear_young()
In-Reply-To: <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
References: <d4e9284c8f2d445090054650cd1639ccf144c2f2.1796971445.git.chris@chrisdown.name>
 <d9244129-e92f-4d91-b73d-5a9f38663e5f@intel.com>
Message-ID: <ax0Upbthl81dNB-J@chrisdown.name>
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

Hi Dave,

Dave Hansen writes:
>No thanks. 2 lines of code saved for a completely untested patch.

So, I went over this a little bit in the changelog, but to be more explicit
the point here doesn't really have anything to do with saving lines.

On the mm side we have for a long time been working towards getting rid of
apply_to_page_range(). I have just put up a patch [0] to stop it from
getting more users in the meantime which is now in mm/core.

Outside of Xen and i915, SGX is the only caller left which uses it on
process page tables and the page walk API already does this just fine (and
more efficiently, too).

On testing, I actually did do some testing as I noted below the line, but I
take the point that you care about real SGX.

To that effect I have now rented a bare metal machine with a Xeon E-2356G
and 378 MiB of EPC, and ran the full SGX selftests on v7.3-rc1 with and
without this patch, and both passed 16/16.

To check in more detail I also put kprobes on
sgx_encl_test_and_clear_young() and its PTE callback during
unclobbered_vdso_oversubscribed on the patched kernel, and both fired
reliably from ksgxd and from test_sgx itself, so the reclaimer's ageing is
clearly being exercised and working well on real hardware.

Happy to give more context or details, just let me know.

Thanks,

Chris

[0]: https://lore.kernel.org/r/c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name
