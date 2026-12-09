Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792218;
	b=zRGIHXPM/KSzOipIxqzP3GrY12nqXtL8lCDhTYNhrxow6N72d60pdRWu4RILAzEP8ruL
	 T2i/3cLQNTQ0JVc135n/2iR2O78kpUJMf8owsMwIT3PQCjLIJRexWWT32mBCgV7JEBh1s
	 z1ROKVxwjjSD6/ZuWtn/ti9hyS7RH4k5KwH6LamUsh8Jdp1MyJ0jz497fZP/1CNvw2ZMR
	 vNrK/OiAnqXl4yDUpYVITZHocMhi3hN7j/0KxlPdtTBLlLQ2KJhhIiEi3ho+R2u4IzPII
	 /3xQdJkkd7GuLcksrPRWPziPZiXHE4Eky6MyiPJPl8hWjHhEBH3iDmVqJj99kQtFImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9c/mDVBPQk2VVa/EtKCUPgO+SUAOCKNYK5w3MAtcKv4=;
	b=QCA4X3px0aDqm640Sc0Eb6/SaaZEqGAIybnDLjsyATniTmB87yMidHlMty3m5p3a9Ud7
	 mtcGpQTKzkf//Pzxmb1BjmawALtZr7Ks0mnMun95EN1/KxKN8e83J7lgXL6LDW7FOlddM
	 tksm1cdoh+bgUQfUzUAxP8Y92/sVWnYmM9A/VOKv4z0Aonuorv12qbDNzENrxho42yMCX
	 EIm0LxP98wG/7frK3OC9SyH4U1pqWxRt/DeSLWnkOj5M1viiGpn9BZAQ6JSOAKZfai6vT
	 duU7cDixWe50L667MhtQMVSlnC6gsdEcNgwb4ZR80iiFAtlVrLIbYoB7Qs+up6Ybshg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjPgoB4E;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B075D606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 04:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B075D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjPgoB4E
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0464dd6b6so3490575ad.1
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 20:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792217; x=1797397017; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9c/mDVBPQk2VVa/EtKCUPgO+SUAOCKNYK5w3MAtcKv4=;
        b=ZjPgoB4EYJ0ZqEtM2E6VgkCi7Kk3sJ2faG1ehI7WgNL6roQHoRoo0U3XUktOifN9q4
         m4zLEtu2nkv/j4ZKVulbb48ZzXi2XK2J80oivpBl/69AA20iMuAQHH+SklJvHtE2Q9e1
         tNQt+i2Nuf8wbLAj7JGOOrsZuThR4fHgFTGkrhumlMQ+IQW3AyVne/1OLvZlFCpUaW+K
         5+jsTl27+yGvP1k8kpxwXn1qW3PyI8wkr/mS5489VKAODFe+ePMEyIgPUwxILWmp5GBZ
         o2HbiJGIGkpBxbQ+np9rjmTtpNuuX1qZ5P3tLzpi9po5wBxIalDI35uHnkNWUKfBEiVM
         k6OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792217; x=1797397017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c/mDVBPQk2VVa/EtKCUPgO+SUAOCKNYK5w3MAtcKv4=;
        b=1fSTfJV18VMOU7MXu7QQ5LAOJUpDasqlTEVkW/WBb2SBDUsZoSabe4bxuDuJ9UGOjK
         q1ASeU3Umd7qiloGGi0eqGsiNa1Vo9IZ7S+y+cT0wO9BlK0c6gXpOHky6bCaj0bpeuMZ
         M85CRi3zoxtEfrljBpPH/hUiMv4wVPpIfsplqj6O1I/FD6BYorh1qy2taqiai0Fj4QF7
         imxkOqyNNx++W4uFGdCKh/vW3ZyVbHuSkRDPD7ao79/9Kj1VVcNB9WCdiGvR4DA9Qkxk
         gbRIfiX6o5AuG325lxLGtfuTXaFrFrVENHMwXNSPuM/1ybQILRNVeKHsP8++cGx9PHPP
         pnWQ==
X-Forwarded-Encrypted: i=1; AL+hErHJbAJuQ1ykuMgw3Va9fRMBnQCRReABzg9Nu4XcjMOVYl2gOMXkOdaqywVcbWg0xBxzv8Ks@lists.linux.dev
X-Gm-Message-State: AB4q+uFED+yD7GbTaPsAapHfZ6I2mynBhaQ9FOozyoYOq7a9ZWktqMxM
	tHEAacQ+mPUB7AEK0L3ec9mnZeEANpQncXXxRXZVerKQ2h1wu2Z+POwl
X-Gm-Gg: AZFdTZd98roL5Nhn74HO4me8Auvov+6sENKOadNYwJNVkG90WFc2xrxrRpkd3jFqXI5
	DBMPph3XfoY8gV6k7DiQV0ghMNlgqi1PkVg5WSYwZ+dlPq0uP4hif3NVumqXbqkRpBlamxk83KB
	ZvYWgLpUrbn2sPrkmTWvq39A4Bpd1OoM4cwkrPTEsWL7P5X9ulyPH7ZvmoucTPuHNnVJlVJjBPa
	BdF4MEm3F/4lmCvajU0GHuQOb5CAxN/WctvhuPeJ/vlB3bGVm6n7HheTgC0A0FGM4sUaeMIRkOC
	3W3VUNVtLjMao8/+i+HEM4IKesV07KuEUXOXxFszFVFldcIJMnYBJnIPkUmHQzbjLxXKWxCTT73
	lrU8ssIpbf2UTaJWD5f+r2+LvFM4CA+vLyTm8T46J3blDhsWck8CiijQLAwhRQc2fX5fxqF+mYM
	LXvx32Y7Fm1l100gxrRjng1/Z7BGgC4022Ddi+xSHWyLdHYIb04kuPLy7llGPWwPDXpCQgdDlmb
	pNzaJGAuyAmLIRv5uXuUDoUD7g6mARHQlAFVHHGiIRIr8QSQpLI8InBAxjr/Qupj6IQX4TJmoXW
	wM3ot6MnjibCVwjjYATl+/cw0q5EVW7F5iXd0Iemk7wRwOYCKXNHMKK8gFbf+yBq9j+j6cA/uDs
	=
X-Received: by 2002:a17:902:e741:b0:2e9:6352:6c61 with SMTP id d9443c01a7336-2f42c559318mr17394915ad.19.1796792216924;
        Tue, 08 Dec 2026 20:56:56 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde68sm7138855ad.52.2026.12.08.20.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:56:56 -0800 (PST)
Date: Wed, 9 Dec 2026 13:56:54 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Shawn Shao <shawnq1@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH v2] ntfs: enforce the immutable flag on writes through
 open files
Message-ID: <axjflsMU1PlcRZlR@hyunchul-PC02>
References: <20261207144346.4092768-1-shawnq1@163.com>
 <f994094a-ea7c-432e-9d2b-154ec5348e0e@163.com>
 <ae0d2c4a624b152c3062da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ae0d2c4a624b152c3062da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com>

Hi Shawn,

> @@ -1054,6 +1054,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>  	struct file *file = iocb->ki_filp;
>  	struct inode *vi = file->f_mapping->host;
>  	struct ntfs_inode *ni = NTFS_I(vi);
> +	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
>  	struct ntfs_volume *vol = ni->vol;
>  	ssize_t ret;
>  	ssize_t count;
> @@ -1082,6 +1083,12 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>  	} else
>  		inode_lock(vi);
>  
> +	/* An already-open file must not bypass a later immutable flag. */
> +	if (IS_IMMUTABLE(VFS_I(base_ni))) {

The same check is missing in setattr.

> +		ret = -EPERM;
> +		goto out_lock;
> +	}
> +
>  	ret = generic_write_checks(iocb, from);
>  	if (ret <= 0)
>  		goto out_lock;
> @@ -1175,11 +1182,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>  static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
>  {
>  	struct inode *inode = file_inode(vmf->vma->vm_file);
> +	struct ntfs_inode *ni = NTFS_I(inode);
>  	struct address_space *mapping = inode->i_mapping;
> -	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
> +	bool stream = ntfs_inode_is_named_stream(ni);
>  	int err;
>  	vm_fault_t ret;
>  
> +	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
> +		return VM_FAULT_SIGBUS;

A PTE that page_mkwrite() already made writable before the flag was set
will not faults again, so the modified pagecache can still be written
despite inode being immutable.

As ext4 does, we need inode_dio_wait() and filemap_write_and_wait() in
ntfs_fileattr_set() for the transition to immutable before publishing
the flag. However as with ext4, there is a small race window between
page_mkwrite() and the flush.

-- 
Thanks,
Hyunchul
