Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298790;
	b=nGIW9UnF/8MLQN5jRbE0ZD02/ChKztPSejmcw41fZMYb4LJyG6B3y5j9NAhhrnyijMTt
	 cwWw/k6JK4tT0TC9IKXX+A9rMsPa1qQsx3xOZDc5EIj44L5Nnp9VunryaGYATTBrxIrAP
	 r8utXqBBnig3NE9W+ybKrZG2qc8XrukdnaGDQz6biwMlFDy09RBvvpjnvDSrhFvEhU1rv
	 EV0NP+3b2p5Tg9UiTRnD5dBlt3OL9y2/h/szeUiFPx3ljV25B64VN+HBOwjfPYS4OwBPb
	 37RbgGKG5wQn/3ZrQLIzTSjVNwE3q8jArbEiqMk2Z3UtKbu4vrjOv5lSQhPSTo89N2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=B8azrR2xvrkaXn4pujjglbGWW9dIZh0aTrny9a4Z5s4=;
	b=Y2dMrVBXVuHiWwGSVtA5UUH/iipzv+5Cl1AU/E8v381r+xqRIrD3T2KSOxt1fWvjdZ/z
	 YgannCGffXuMNk2rxQ3V4Ph4358SkU8vZCGlTUoXkSuIqLfW/NjuUnSWwakDDG1qOFkY3
	 1h9PYGqVV+SFCIqFNch0jfsFbtOGR0/ioRe+2V9kKv/TUsPckNvCjyKrQbHWB8mfet8s6
	 8z5msuB3noZl+7vU8peM1azcSOZ6r2YWmAuUacwymxMFqRWKZMBtTBMRmW4c0eUcMIQ+7
	 35Yy23Pg34GmFTDpI1/WxVIyRjznWLrMQiXWi8vRFYpYfDg+2dyTe90pyZ+WJT1P8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4mR7M1+;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D501606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 01:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D501606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e4mR7M1+
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2f59de176so128064b3a.2
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 17:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298790; x=1797903590; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B8azrR2xvrkaXn4pujjglbGWW9dIZh0aTrny9a4Z5s4=;
        b=e4mR7M1+bcTBgd4UWKEHiXmAc4UUodxUj07OgQiEqM2MlGu2xndyCa3W5kpMyp30Rn
         XdhIppE2O/IDBWAMS0NsFFNTCpI8FAotaphvfYGx1LGsFO1eGAkKWEtzx+fRkh1T6w2e
         hFjeLq3yiyryawFoLgBZfzaQSDyn8UpjeDZn2mjwcPvA/0rNjpas4bSOy6hAczQNoFXB
         U4uqM/rdohTPH81VD6+2IfbxDc51VaFab3U4nvYkboX6HjPzq2DZf5h+yQOl2h0JbCWC
         lTxzgj+F43mBAlZ210pvLTv2ff05srYbi8Dc5Nbhu6mKuyotXyz6zgSYlpSXtNkvnt+y
         0DIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298790; x=1797903590;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8azrR2xvrkaXn4pujjglbGWW9dIZh0aTrny9a4Z5s4=;
        b=Yood5ZWZZRxwCHesrAy8ME6sgKUF7kgu/HnT+ON0VPKXSIrX6cKFQYIPLaOscNckHa
         NoiZafRZ2MzX/I2O+tt+T6InlUuyamBMkpgovZAUPbvXff2BdGLP96UkaOzfFwnXlPIj
         jDj+qE+wVbw5n2j3JThTHQgZkv7BlfDBVm+2taiQ67U6w7FwjTuLy19tubyVjSecJgiV
         cZ2Maf3E8LlclaqcpsmgmyJyCt8FVD5nxoc0Z90ew6QDmumZAq8FokbO96m646fpSySU
         erD2tMBf5P6G16UVd1DapRPxFvzHkFUJ7tnq+x4y0PHlsCZZVzd1XAKedzof86KkhdAs
         jJng==
X-Forwarded-Encrypted: i=1; AL+hErFSj43t9QWr3KJzgda8uLAKts/TjoYopr1CGi4Q3joE1jTeBlBMDLP+IsPRJQ0CDM3y3aHE@lists.linux.dev
X-Gm-Message-State: AB4q+uFKxWxmXK/Xq2CqPBcvfzuJYPWL1novW0uE9JJFHfgVP1Yt/vhd
	ZBCszU6enpXZKKtllrlg4Y7EOAiMFN+fIPewikhlWsgpmJpdobfK/fSf
X-Gm-Gg: AZFdTZcijN8nyeGgIgye9shvuq1U+2fhpfIpGXW8c/c1KYRgqBy5UuTN5p+3DAcxm03
	8wv/nUH6K00EDYm7GOuaTI/vNF+2eWNhjwzwR2L71yEw91oh91t5UfNWmA11H61NdKPfl1eBq12
	qEnixHiRBfWzkw3Jxhn5RP9GNzkHVuw4QN0d/KTLoF8/B44WyHwBlhuZKHy0oWfpnF6oO2nH71M
	0YYhkz69phaTwWFdkiVVw04K8UJZoT9sJHZmfhryK3PyiNhF7u2fkqB70U+CqKdYGPCDYRBIQMf
	AJzWGzCo0uXAHQ8hQi2Em5k0gfLfa2laIs1RcMwOR3V6yt4mNR3a+7DwfK8uzRotzfl3OJmbAQS
	5Y2RQK9xsvpK3u3G8H5zdkTahkNbHrJSoiY7fm7FBIYIZlUCabBhVRnAZqCzEzceQeCWzAp/Myj
	Yzw64Cj+FArYl4qAjPC4/fOGASl+qqp88WjkWNpBIFIL7Qz9I9JAws/5AWfdtQqa+0iO4sB/vAs
	Tg0POS/BpUwoY451/usbL/LrN62VxDGjxi3jwKWLE8Mt8A9+SQZ4X1DdoBTnlKw8/QS34dK3aAv
	mcCoo0itGzIuDEmojWeo2NGjsNCeTj4keilEl79YvCIMpqThLS9j+T2+Mr/nLxByL6vSmz4zzqr
	ItzjI
X-Received: by 2002:a17:90b:398f:b0:3a4:7730:33dd with SMTP id 98e67ed59e1d1-3b8ea028c85mr7013637a91.58.1797298789623;
        Mon, 14 Dec 2026 17:39:49 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba5881sm415907a91.10.2026.12.14.17.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:39:48 -0800 (PST)
Date: Tue, 15 Dec 2026 10:39:45 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: liubaolin12138@163.com, liubaolin@kylinos.cn, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: unmap the temporary MFT record before retrying
 extent lookup
Message-ID: <ayCaYRmOVS-S3PgA@hyunchul-PC01>
References: <20261212015255.44306-1-linkinjeon@kernel.org>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212015255.44306-1-linkinjeon@kernel.org>

On Sat, Dec 12, 2026 at 10:52:55AM +0900, Namjae Jeon wrote:
> If another task attaches the extent first, map_extent_mft_record()
> discards the temporary inode without dropping its mapping reference,
> triggering WARN_ON() in ntfs_destroy_extent_inode().
> 
> Unmap the record before freeing the inode and reset ni to NULL
> before retrying the lookup.
> 
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
