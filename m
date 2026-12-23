Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001935;
	b=cAGuZKAvktB1hfGfJkClR++JZfGEZCN7HtcoNxWuSx+XEtMgbjN25O5OXFAHfkz1qiuw
	 barEfxEhy0RfR5N362bxiT0FL/Av3jleANjAicn7InOFKh5hya89suhxGqh0NqmG/o7Gb
	 xLnGXoT2mI43CX+FQ3quvWRMLI5KI3y+c0gPlhxi23d3dvk5MIFMcLUARRQxg60zJX1GQ
	 dSJHWU6YyQhUrciHVOKpLSVzfrUDJJjIAGRQLTZZE6GMALvreLujrOzeWbYw++VvNgntu
	 73p7d6UKSPmCOI9qeyvLyzqOKP/v2/cCBQ3GL3sVZoza2As5TaEAqAENk10Ow8B70Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VlNZKRUv4gEyzDlvQMml8CwgsARvafqTyiP/nD1+gqM=;
	b=j9Obrr1zFpOYN16Xhs4QdilJHwbJw26LoHhzVRvnOnI7FkjUmVuFrUDLdzlplmTKu0j0
	 Rp+xnw918uS+1lKImdxLAMFXG10K1P+84kZYjhHJjLmQnm03H74FJ9457E6e/CH1dNyPo
	 GlDIJ1IRq6pkZ3DhDY53YczPXJvl6Nt3och2H07XiiKEMEg6MuGqEkwqYcWNL5EYQM/ke
	 33MeWjXHlaG5ipmVbu7DFJBw/zkrPGha8qgoCmqLAByx2RptwOnbN53nG8fEGHEnj3+nG
	 /0ZvRraHISTVdJSIUYEZm6m2uW6lC9m9GFciIpwYtCnoTQiIQBjxafd9UHV1y8PeiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4yooTH8;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC028606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 04:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC028606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4yooTH8
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f156ce1844so825971b3a.1
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 20:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001934; x=1798606734; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VlNZKRUv4gEyzDlvQMml8CwgsARvafqTyiP/nD1+gqM=;
        b=O4yooTH8/EN5gY95RITzm0JVeMThW+Cway2reWNDqaFZroIQBR+AKNpfCQzooQ8Uj4
         /4BsgAMy4RcJEp68zoEZaAg+0Rc2Oh2IGSRfIDPVD4ZegjbT811OTYyt1ALqzq2F+Ozx
         WoMdxODsQIVdJ4+NFeBG2tbYpBGgqQtUsx+U8RwnLt/ne9/MHUwS5MNbsnAcErYJwj8o
         RErCjxBaEhcZ/7PK8Wp8uWAXTr/ve1sBdOshwbutN0ROJ9oqaMhET5ZWb1g2JBLYo/rK
         ohpgZej/bMi9N+VmIuYf5JeYngGrUeB7/rBB9QoysJr2mmmWf7hghZ5m4FFq3iV/jxdN
         VDjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001934; x=1798606734;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VlNZKRUv4gEyzDlvQMml8CwgsARvafqTyiP/nD1+gqM=;
        b=0bDwqT8FujwaA/7eFDEGwfVQqhV1zt70AgWQrG2ci45M9JIUPXv1oW5T2KbAmC2z2j
         glk1mHg4IzRjJ+UKIorT70o8cD7ANQ4OK6gzYgchtNsTnOy/5ONP0gRAyBvngBu5OWio
         bRMJqXq2ktEE8is5l9dsrRM7J81vrSZ36U4IVk4O7kRGMgxsP5Qyy/PLeY1RuTgxeu1n
         pPOebz4aih5Wkbr48KJtSIyg5FZ2b7PNOH9N/lULnbI6lR/UQa+v5pc36YxYrblHpBAo
         pi3tUb8Ono1oXiui88pxyglnOWPzq3zdKYtGJqc6do4ZXcytTQdAdgLc8h3F748trz/M
         I+2g==
X-Forwarded-Encrypted: i=1; AL+hErH9zWBxPwwC2o/Ie7y79mHHUAKFTGwU1veqRhItGuMHDrQNPF4U8eGQ+Vw/4ZDjVgXHNMZc@lists.linux.dev
X-Gm-Message-State: AB4q+uHqo+i83nD3r5j40VR0n2QTjTbEF5H9WI5gnufFdcBTIs0ZPLAb
	xqnYvmf6joUMuTz5EdfFAlg7aT5d2ri4QErATYsDEoCxgf0hK4OByoXp/nJ0xQ==
X-Gm-Gg: AZFdTZffoY99kYhWc8hJG99nt8IOXWYAuv8njjvp0nYqXCN4cH6GdAxjUQqi5riAKMZ
	VUto/kZg41s/mPQ4fUyTRp0LwXCyY5++xcWrQMKs1NFHOqiiSElXyq4gRoHwkuGUlx810hxTRUW
	AraNamEyFXHJcxQwjDlp0Bhf4AaTnXa7mJu3nFyu1/NY+zmE1EuwQ7dy2xF0SleINHzsPEjHULt
	zBNBs1n8LV1OUnbhwRNyZw+2gIRqOrEAb2maEzhGQiPP54E55IBc2syhKoSA7M8qS0N9/UASH5b
	WHkZ/CAVejZfPha4oaMVAOJPPlQTbFdsqAHTjOiEclDnompRRh6cYdYB/7sw6l42nRfwYk2nTEz
	vyXULmd9iaTVjc6V6d23WTWAZy001CtUzjLi4jmIAMsXL6Rofu7zNW3uRwa41iFr2z8t/luD4R8
	5STmNPe/QE6Ulg3VRfXyc6eaj0pIjH7ycxzi6m/UQbc7TG7eWNSgQO2E1a0qxJXQDGGU/C7HjQV
	+i7vFkdsApo78NVFmNPM9ZvCyDWWSq3Gl1Ud6IFvM0SXYNnrU0lI8mPMl2giiLypSPk2ZGHgJiH
	ec8WEfRr9+u7fJDcXcp8JhmUQkpgoEcgleDlPOV15hPM7svZRpICQi0Gy/aYEpG/UjYeXffTh4/
	xseJR
X-Received: by 2002:a05:6a00:928f:b0:8e3:3a31:40f8 with SMTP id d2e1a72fcca58-8f274dc82eamr3370262b3a.30.1798001933973;
        Tue, 22 Dec 2026 20:58:53 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm9656821b3a.41.2026.12.22.20.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:58:52 -0800 (PST)
Date: Wed, 23 Dec 2026 13:58:50 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Richard Varone <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com,
	ernest.borowski.git@proton.me, ntfs@lists.linux.dev
Subject: Re: [PATCH v2] ntfs: map all extents if the first one has a single
 cluster
Message-ID: <aytVCqjs1chm8qSC@hyunchul-PC01>
References: <20261222114623.154272-1-rich.varone271@gmail.com>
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
In-Reply-To: <20261222114623.154272-1-rich.varone271@gmail.com>

On Tue, Dec 22, 2026 at 06:46:23AM -0500, Richard Varone wrote:
> truncate() to a smaller size can replace data that the file should keep
> with zeros, although it returns success. This happens if the first extent
> of the file covers exactly one cluster, more extents follow, and the
> runlist is not in memory yet, for example after a mount. Extending such a
> file fails with EIO, and a write() to its second cluster with ERANGE.
> 
> Such a file is valid: when its MFT record is full, its mapping pairs
> continue in other MFT records. ntfs3 made 14 of them in a test with 140
> files that got hard links and then grew by one cluster at a time.
> 
> ntfs_mapping_pairs_decompress() ends the runlist of the first extent with
> an LCN_RL_NOT_MAPPED element if more extents follow, but only if
> highest_vcn is not zero. It takes zero as "there is a single extent", but
> zero is also the highest_vcn of a first extent with one cluster. The
> runlist then ends with LCN_ENOENT after that cluster, so
> ntfs_attr_map_whole_runlist() skips all other extents and still marks the
> runlist as fully mapped. On truncate, ntfs_rl_truncate_nolock() extends
> this short runlist to the new size with a hole, and the hole is written to
> the disk in place of the clusters of the file.
> 
> If highest_vcn is zero, use the number of decoded clusters and the
> allocated size to see whether more extents follow. If so, the runlist of
> the first extent now ends with an LCN_RL_NOT_MAPPED element.
> 
> If the other extents are missing on a damaged volume, that element stays,
> but the checks at the end of ntfs_attr_map_whole_runlist() and
> ntfs_read_inode_mount() skip a highest_vcn of zero and take the runlist as
> complete. Make them refuse it if the runlist is still not mapped where the
> next extent should start.
> 
> A highest_vcn of zero can also mean that it is not set. This is accepted as
> before for a single extent of several clusters that covers the allocated
> size. Refuse it in two cases that gave no error so far: in a later extent,
> which can never end at VCN 0, and in a first extent of several clusters
> that ends before the allocated size.
> 
> The problem was found by an AI assistant (Claude) that looked for the
> cause of a failed stress test. It also wrote the fix and this message.
> An automatic review by sashiko-bot found the gap in the two checks, and
> Ernest Borowski pointed out the two cases with a wrong length.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
--
Thanks,
Hyunchul Lee
