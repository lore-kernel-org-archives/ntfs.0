Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881958;
	b=4wJH1HBHJc/vfu7PkeKCNOMif7q1CtmqK2Mm/MsCG64tebNCl9s53qi+87PXRFeYD5WC
	 QpAegLUJD3TUxfrryhI9nJW6IP6jkcEb0GSKP4uLTVKm6qxJjv3uS3mVb27vxbMu42G3w
	 dv61y3epB8vUuuta0l2LPs0a477lPyKqfFIDbgBBZwo3r0IFYq/Nc78OonvNmycPmrGHH
	 fx/oXe48B3QwkiUe1VRX9kcU/4Raq6Uaqf/XUvTi/twXcvNb1AQY3jByd3ejCIIH6yP/4
	 G54tYmffcDuDmFUx7uyOKOcK7hjdBwcsoAFXFOMGRcoHoH6w4A58rFpXUBc31O0cppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=t3zHsSJsY/DA88BhMw8HzwWZqQuhwCnvcYyLyRPx8Hw=;
	b=c38EGUUYnnqgxWIFTlMMK1sH5b6lGx+pU10O2nqXrCsKcwmmoXtyZi9znjRQ2lWQARvu
	 sAwSyrHOjJ3qC2BIyFrt7NI9Ix3m5t6llt2eWNEQwBHrV+7FbKRoy3OhiMh9pZdZ2gv0o
	 eezilkml+sO40IYnmx7AsfTjnzxejecM4F99fwoOcyC8/DGMkEGC8mxQWhlaobhPSQDuY
	 JQ+YTmHcbevSGpCqqUt52CLlM8+ZOghi5RQk6JPmm/6lRO8oMFvBV1zbUsh9TNiU5sK08
	 USh2fTcAkJi49sCsANsIHU+zsQm36wl2otoc9zwnMw+JY2ex++yAJjHZIzmnzW2ELuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL62WLeR;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58282606A31D
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 05:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58282606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YL62WLeR
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5adf7eacdso621900c88.1
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 21:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881957; x=1797486757; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t3zHsSJsY/DA88BhMw8HzwWZqQuhwCnvcYyLyRPx8Hw=;
        b=YL62WLeRWkRVpW6hfSABIa6kGvwraAaCpkwMPTwuB1HA0pvD4Ayu/x62LIKvaSDE5y
         iu2bpkG/hGjgoc79GfD3qncFav6TPP2JgywrovCTk24s3NIDh60ePRfilA+wLAW7+0ke
         t3hc/LVtiqqqwXRamasWXSgfWnRxjHYfLDdXij15rSLNRkix4U+Vc6/Ma+zn/IZMUrdj
         POaieRnEkUQoXrGWTganr8y9Cj3pOu7ZB9CtGsMCmRf/+tOLyx8w86XzuKiOuPvOcDDc
         TIiXnFipWVB2tceTiiFS5/YhFyzzFEHdOe4KXtXI8UyKlCQNhNR/lEYiYZhCON83LM6t
         yNKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881957; x=1797486757;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t3zHsSJsY/DA88BhMw8HzwWZqQuhwCnvcYyLyRPx8Hw=;
        b=Ej7rsOVttEhU+QkJLtJdgSUxzb82JI/qZJ5u4fcnWLr/M8FR1WUQs+QT3dqUL7oT1B
         oM6Tb/h8UioJt6+o68ddNSGYukNu1/ksGB6/pohMqko9cZQVhJr3DRLWUyf9igriirtq
         PyREEvh9Rx41nhnyaiLFroguMNWeMweXzcvLg+VhixldbtE1ws/R4BTAg+LfhBgeQ62T
         RRiUOz8SvfRmlZWVYCQJV2EQJKDDFE+Wu+Vvc9SwS8M2Kg8Jlj/XXl/RIypHKnaCPjWZ
         rjhcCcc5ytZMyHlsMZH0WJk02/4TRCvbh/GQ9nzwYup2Wox8WiXyG/V9Jhr+brh1V1V3
         Qq5A==
X-Forwarded-Encrypted: i=1; AL+hErE543rKfKg0BXqMJ6knFgWlGKFlGHKKBZ9KZGBVG9J/nWsGNQ6QZ4MhYEazMB7I0R0rG7wo@lists.linux.dev
X-Gm-Message-State: APuU4Z/hcD0v1ustRfcg9xQQCptFPCzMnx/ECBeYKC5Ujnw5rfi57KqD
	jGdZn0VWI7iZ88bWl/HT+e1gjKJc9o5iCoZ1l6PtifBrJrml2RdnQRpH
X-Gm-Gg: AZFdTZesWSdGRXgw/ZwgBYF4UU3edcFJQVmOhDcpeYn2ndhMJ5FEMjQWhYm4YaO/s8l
	m3lZdfiO5JbuMqYQ/aHGYWqYe3bYctpfr5BsLxZG26Nvjky1FV3ld2xt1ldjMEg5VcyyBK+x7jm
	DmjfAa/PHPNf2N8cXdn+U59JJmTI30xPCJ8z6W12ub2UxovHupfXZt3eON7Lrhhinma+hJox95J
	VjOwaeD1+EtxOlIIM5QlACm8/tcI+F9i1Lv7ij/IHUD8jyegyFc1mhdHX8ymnDukdg2PuLGj2D/
	4iU5MUxBdXf5t2jETgGV9IQlcmATAI1/po04ahqN4UgxbPuS5vSVGSSZseBlPg3on2DwBjRf2Ll
	vAvuegaY/toS6pzdRlKZp1dMZrRXCAGmg3uJ19qSGObdxiO1g0GrABre4gbIFpBnWeAYp43OQ0q
	f5i7UYTdkLpAnJsqysX/bWhX5pLP90ZXhA3XD5Hvb04WVJz7IT24fzoCssS4K44LiRahDG9DOZx
	lecBAx+FXxEUJETfo3Tz929bBkoJVx7FDtNuwdvQVkzIkgN6l1TzWIHYyJKkuYxgF918mqbQVdl
	WeOvlb8MCG5uk85uT4o960TVT+R9U69kd2SFPnMNRgkerWqrCYzrw8E=
X-Received: by 2002:a05:7023:cde:10b0:1b6:b42:34eb with SMTP id a92af1059eb24-1b60b60bf8amr675866c88.20.1796881957212;
        Wed, 09 Dec 2026 21:52:37 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b06bsm16207938eec.12.2026.12.09.21.52.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:52:36 -0800 (PST)
Date: Thu, 10 Dec 2026 14:52:31 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: liubaolin12138@163.com, liubaolin@kylinos.cn, ntfs@lists.linux.dev,
	Guikun Yang <yangguikun19@qq.com>
Subject: Re: [PATCH] ntfs: fix mrec_lock recursion in resident buffered writes
Message-ID: <axo-H5JzdVVGAxHP@hyunchul-PC02>
References: <20261209114110.6133-1-linkinjeon@kernel.org>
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
In-Reply-To: <20261209114110.6133-1-linkinjeon@kernel.org>

On Wed, Dec 09, 2026 at 08:41:10PM +0900, Namjae Jeon wrote:
> Resident write mappings hold mrec_lock across the iomap iteration.
> When iomap faults in a source buffer mapped from the same file, the
> resident read path tries to take that mutex again and lockdep reports
> recursive locking.
> 
> Describe the inline extent using the inode's data size and defer
> mapping the MFT record to ->get_folio(). Acquire mrec_lock after iomap
> prefaults the source and acquires the folio lock, matching the read
> path's lock order. The atomic copy runs with page faults disabled.
> Keep the record locked through the inline update and release it from
> ->put_folio() before unlocking the folio.
> 
> Fixes: d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
> Reported-by: Guikun Yang <yangguikun19@qq.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
