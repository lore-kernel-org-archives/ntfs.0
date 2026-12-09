Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778330;
	b=iteQBFvl/fPOTzcmNGJ3ey1A/uEWQhoQv1hkw1j+LPt9SUPdWAHtMxlCM6njBBIEM5Pm
	 K78yJqGm2fv6KytVNRM7lVFbUlF8OFkSDIiQzMliBd423mcfNoBeYM1RtxrV7z43JBxxH
	 NMcJllfRoDarbYRc6nwzf1nv+1Scaa6DOygFOB0Pxb0XjerSOOUzQgOnoz4/sSug/WTe8
	 +MUeFGzp3FmWu1HiDUzxzSe9I82e+EqDiPItD97VUaw26RiEG18lCb2Sa1zmx3/PasQ6r
	 4ZHcmwbmvu0sAmwvqhTiLZLBmI3MI5aRNAO5iFdEnP+ETiwXTNT25Cv3ZDhd5tk9LkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KvJ7V4bGMo6qRMmJcQHD64p0QRUIcbaqeJvp62GMg5E=;
	b=LjAYNHTZ+x0nVofOShTu4u2scdWMhd4Y1elSu8LMININb252oxuzRA2PdesuCWzYmTMt
	 8PpYWK5slyrpptxdTrIc8d0csWgYUgiShltxwkrkIvqIQ41vGm5L3vYiM9yuoV7GXGWN5
	 d/Xr6gxuyzRGdnMBN68e33mt1oT01FwCse1oD0djIn9/N0StcLLWEsEPtqmHZYDVh1fpz
	 C5kUT5+NFPMiaLeG6OzUgdSgprsoSW/5kGyTr+b08hFy+jniAM5ZkcFytoI3WlcY5l3Ha
	 7GRkCOFAlm1JxjDDDM+rXJrXsW6Z4M39oTYS99MtRIem049Kc6zUJXei5S54dql0Lwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUsFnVCl;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6EE9606A320
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 01:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6EE9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUsFnVCl
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso669763c88.1
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 17:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796778329; x=1797383129; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KvJ7V4bGMo6qRMmJcQHD64p0QRUIcbaqeJvp62GMg5E=;
        b=KUsFnVClcQWyQ2racrGn1hAhhC/L2wQT9UqBG820Ys1L94hOyiCiFDCFn8bEHrSaCX
         D191RLA59KRjLjsyUGZdpxAt34IPYm2kFyMlNO2rRwuBoBkzoVcOkWPfpbMRRvOmS6O9
         bv34JUbvT5VbvtEEg3kprl+4gwUHnl8kaoeC+Z2bMweuweLiO+OuHYSVm8aWrImK2fS7
         T2MELdKqVXaZYTN8WQ1U0lXH2Via04YLf//0jzaGGLkRtHkxiDCbOkOX+NYLNfGyteDP
         r/6b+M7HlK6wFcr+sAQM6xxA86cKh2bVMj6LlSlLGLB0ZyMMeWPUTqIeYEfzbZrofjsY
         6Jfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778329; x=1797383129;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KvJ7V4bGMo6qRMmJcQHD64p0QRUIcbaqeJvp62GMg5E=;
        b=HlLAFWDGBv74wYqBoqxsLehJgrQv7vr8wQ81wb+US203I8YObGg5yVCqh1xF4Tts7g
         xJ43Q+2pVRVS6y5Vr23I29fD83pRnESWtRc9Gl0qK3dTOHJiZWt6+1JqmW8NEWdxbixg
         7bNcjIdN0sbXeU8eq5kOdmju7tbMHDWkc7nwVgltP5549K5RNsLgGs8IVMmdDvIvSAIK
         I5iHm7+c2Qv9GGUtJJfi7LeZC+1bupDRucgSAYCkQ/XkL8Ctj4cRjCkmlbfD1XJfyaiQ
         hVtvShhQjHa8MGan412RCCIIFLOwKJODFeCUr0lXJ4hl4g1xnMUipbfrmDMMMhwyGimT
         m77w==
X-Forwarded-Encrypted: i=1; AL+hErFAnt87muYeQeiDLdsOU+OcwvqhiLq6entqAQZDCkl0oVoqAm4RyZNkzRYsf5/5OcdeytbL@lists.linux.dev
X-Gm-Message-State: APuU4Z/y6uZwxtVxFLWC/4w4bgXlLCd7s+dnJ9SGBntjyp+h1rviwCax
	YWBfaE0u1MBEvilUVFdqkicE0bpWMByc6bt2Kd2dyad+Z7ZnG+BhFcUe
X-Gm-Gg: AZFdTZetHTV61mQ/4OoQoZxqLPyqie24+u2InwiUm1F+ZMmZ5Drna/bCNXzY9LjBmR9
	hh6AoDt1KVShxZoSJBtVK8jyUzwHbjL4JuYKIF5UEcLZ+78e8EhH3675CFyI4g1rsN0whPBdTWP
	/m6ug94q2Btn9XB6eoeVEps//BDNm9NbdUp7qBZLrkojsQ1J/QTqybbo0p67yyKZGOU0qnNrrZa
	Eu7paBa9RzNpHPpt84ALjkbv8a85z3E2X+mybV5SdNqsOD6UOesG1cuvOYvKFiOb8fq+AJtHOq1
	wEmPPktLtp9quVw1u4hZ3OiFfXAR87DjywqtXSKJ72G52YbXMnI9EqR6oETq42s6m+un18ae9E5
	0bCd3iPAfky3aOJKVXJNftkvMN48RF7TTSJcAPJkNQn0XyA9SLY24VYfkz8q3fQ/gKfnDdlJlzp
	JXmkvuwm3TJ2pshDky65mX8vyy9mpYw+YR8njth8zcDqdmQWnB9OM2T4xBpSqJtgksGWIfLTNIN
	teAUvnwrFSC5kuxKANafRW+exiiVwd/UZcFoHazV4gdzLoQRxh8DOsgci5I27gIQgzlWB+6G62j
	AkJwv/F00vwbUrb2Sg4YT1PYrshqUwe85VVEE2qa4XHC/0TDJXQdnPU=
X-Received: by 2002:a05:7022:b192:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b5fe889bd1mr794285c88.14.1796778328779;
        Tue, 08 Dec 2026 17:05:28 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23c2fsm2011960eec.7.2026.12.08.17.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:28 -0800 (PST)
Date: Wed, 9 Dec 2026 10:05:23 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: write new sizes before freeing clusters when
 shrinking
Message-ID: <axipU7FYbDpel8r0@hyunchul-PC02>
References: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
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
In-Reply-To: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>

On Tue, Dec 08, 2026 at 12:55:20PM +0100, Ernest Borowski via B4 Relay wrote:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_non_resident_attr_shrink() first frees the clusters past the new
> size and writes the smaller allocated size to the attribute record.
> After that, it allocates a new search context and looks up the attribute
> record to write the data and initialized sizes. If that allocation or
> lookup fails, the record is left with the old data size larger than the
> new allocated size. After a remount, the inode is rejected as corrupt
> with -EIO, and ntfsck reports the corruption. A truncate reaches this
> path through ntfs_setattr_size(), and a failed buffered write through
> ntfs_write_rollback().
> 
> Write the new data and initialized sizes to the attribute record before
> freeing the clusters, and only lower them. The rollback of a failed write
> can pass a size larger than the data size to keep the clusters allocated
> before the write, so these sizes must not be raised. If freeing the
> clusters fails afterwards, the attribute is left with more clusters than
> its data size needs, which is valid.
> 
> Truncate the page cache past the new size after updating the sizes in
> the attribute record and before freeing the clusters. Because a shrink
> can now fail after the data size is updated, make ntfs_setattr_size()
> and ntfs_attr_truncate_i_locked() set the inode size on error to the
> data size in the record, as ntfs_write_rollback() already does. If
> looking up the attribute again before making it resident fails, log the
> error and leave the attribute non-resident.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
