Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704697;
	b=t5hOCJqr+gL0HHEBRaqfL6Q6rjW1HIIYyzi3HMbJGhvt216q0DXyBPqnbcFdEhT8ltID
	 wdv4JbfLDGKfZEhsliRHjbnnV51Y863y6DxqVx0vRFbfIqVHsYVmvOJx+SU0UnH2FskJm
	 lczjdev4k1AU8+QgKmC291mqnExk3SfZjodMndVuu28AhWbTPYBllpYp26dlmpuDTLORk
	 X54WiM6NIF4Pdeg7lJmukDUElcnniQPaWD8bUtPH4SzvIyn6uaVpHHMSf47bmmnBK2BJ4
	 49XZU7NOmAoIoxEfR7QJCDtKVoD+2Gwo0Fx22oWzpGrXgTkMPYISzwNcLQCB/dh0Wrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3CLxkZsbTKLGht4VgHoIqGjJpq2zaEoslgMoQWVrPWk=;
	b=J1nUAXLI55h8sI5hfX0w4Otcyq2F/R4UGIN7P9/i0xPAhMNrURDVniJ3Qb/KegLNyLDm
	 G6oGRUVvzOXlK4MFln/TMnXaEwxHsYrTaB/rTKLeicBiaqm5GIFpufC4Vz/pOdcEN11nh
	 unzIGzkXNdK/BHquAQRP6Fz/c/KEcCjLgBUa+mWjQa5XQyZd2Y1IIBvTeBNCf1lG0zL/8
	 VoON0TjQwQ2sz6MQyfszxRbCx5fumlbLL1mFrXXsMNAzSbcMFSjRR0+3Oj01jZ0iIpkA7
	 fMVGlJSbvn1VRzKgYNbsX7qNtCmi6XG8c0WwFpr6mHf+4B1jtrQxxXCoMwPzMnIRxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAhNFsua;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2529D606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 04:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2529D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LAhNFsua
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so302024a91.0
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 20:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704696; x=1797309496; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3CLxkZsbTKLGht4VgHoIqGjJpq2zaEoslgMoQWVrPWk=;
        b=LAhNFsua8FRLhBm1RvcIlr7OHhigBaaOPALS2Jec+q1W1scpYd6GJXwDasLBo/zRHN
         S35kJ1mlHvJyPryrRSY1ix4asOp5MSrXUJDz7cY1qvdG+y4Ql1Ckyy/2qbChWnMSXrTX
         j4OvgeEh6gtGZTnxwvQHaJd8XAG+xNsSCt9FbPXjl5qLpMH3trttIv39VFCrRIHpYbwT
         CYdD1v1kmp06xd/9hpF4D/IxwRIgpTZ5+XBRbLHL8B/2PiD1Dg4kX2FScAvuwJ5+W79d
         /LWq9AQoBURLBtFhsC4yjVXTnJ7s2MdguW5FKRZb+hJRt84PWeHwJB/9ZNIO3KvEhUxD
         bNqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704696; x=1797309496;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CLxkZsbTKLGht4VgHoIqGjJpq2zaEoslgMoQWVrPWk=;
        b=ykYl5safXCDMVU0+gwy/hDeetupruF6ffPJg1wE+jcECPkGlMnRggSvdo6cLtH651h
         1CegNckHFC14Buk/+DMhZ5BWm3qNfgdusBOOaYVHElzT5n23DdCuG9rbYZ38u8Y5KJNH
         htmnblmGIBcuoggMKxAtqEMClRM3kKPvwS+xTEJPKCDDdLx6gQAfaatky47OL6SLuXOx
         gFy2FYj4KRCVjCvIY/M8vDwBckp8lZCa4ZwtXaZxhExfQONAZf4axt5aiXhZcJDYgdLo
         qkDTTAR62q8EtZ3Zq8+AkWjtD0wq1BunfuH6gDhztUkgC+ZzmSIpr1U8uJouaz3EqNIU
         /JIQ==
X-Forwarded-Encrypted: i=1; AL+hErF08nGMH4FC0q954GDE/JP+HdEtHRApxSUZ3mFcMnuZlZ53xk1E7YXuNssrcz/BIc8SiyOi@lists.linux.dev
X-Gm-Message-State: AB4q+uFFHS7EzrToO/eqZuV5IRpurmjexVBbJ+Jw3hXMM60TTh4+29A0
	bg9u6O2ZWzd6q2juM7cnwelDSIsFLtbv6ZfNfNNryIAmz4Y9lLmEUYdtdXeDCgV1
X-Gm-Gg: AZFdTZfs9rghdcWU8nwjdrMnkQcmNt46RYyOt5Dl4H3DxrNvfR/o2ocFtcrK0zgOXrE
	T/IPXtvD7LxW6PX5dwsfryQ/ak8/5ass1DI6GCLwrM2CD2LHLO7lQkTJHHM3h8TD83mrepM+HXZ
	+N8sFWQD46x57M+qQnxosccGHk1igtFRkjw544uCVW4XOw6kp2hbJ+BWdJNJNxiA4JFMl39ZTQ9
	NO1+NvhFM2otcj4peK5UBs1ha2gLNLduGfOaGhGJepfkMihfKrqPT4kFw+mavJPHX4haaJueoJU
	31phZsr7G64o+i3u6E7AJ36pmkZBcYh+o/vMHyuEn6gddgjjSa5bisw6drM/sq5I9XMYUl5S7pd
	kyIHTZ+G/hj7xpxUh0FdHbi7gwi+NhP90rO7mo+BM0FBODiVnAzsY3jnuSkuUOD11q3Z4Sk/Rx1
	qNpgn1Tvugkw19g1Ep1iN1+3g+oz9aLKQdvA37S+XVkoDU/mCTOPeFYiVJkDcBuCLIBgDI+T6wh
	vbSxr1gZWW6KtcATr/roTG4TOjeaEsPlqKNViIX1QnDiHcP7zavMrdvDH+b/SfGTrwIP/5/M3pl
	Qv/RdwjDrZe4jZB8FAwgf8AeL5qZsEH+VhfcyvAO7bxugw03f9AVTw==
X-Received: by 2002:a17:90b:548c:b0:3ac:1629:4091 with SMTP id 98e67ed59e1d1-3b84bfcc3cbmr1153378a91.45.1796704696405;
        Mon, 07 Dec 2026 20:38:16 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm7032308b3a.23.2026.12.07.20.38.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:38:15 -0800 (PST)
Date: Tue, 8 Dec 2026 13:38:13 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Shawn Shao <shawnq1@163.com>
Cc: linkinjeon@kernel.org, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: enforce the immutable flag on writes through open
 files
Message-ID: <axeJtT94HCg7LRFo@hyunchul-PC02>
References: <20261207144346.4092768-1-shawnq1@163.com>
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
In-Reply-To: <20261207144346.4092768-1-shawnq1@163.com>

Hi Shawn,

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5ab0e3437d671..a01f9a4be1621 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -880,6 +880,11 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
>  	if (ret <= 0)
>  		goto out_lock;
>  
> +	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni)))) {
> +		ret = -EPERM;
> +		goto out_lock;
> +	}

The same check seems to be missing in setattr and fallocate.

-- 
Thanks,
Hyunchul
