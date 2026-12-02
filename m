Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177739;
	b=umM3HZ68VNebcCWwmvCRQkF07m1uAfsf0hKlRPW8PS2LiX1Fi9HdhCo1XFyiy7/oTdw/
	 Jb0364Wl4lT0lu+2hbxyP5/Q6b46eu9/SeHUBLgDob/75413OULGsglgZ1Eynu4wO/OdT
	 3hCQX6a8WtHbTFTEs72b5cRBaruXXlC6UGRo+3yJpRyq7zJAiQ+qohd9pun//sVMec0Wv
	 d9aSW0ARGVb5nVyYE8Qe1XP5Z2TNSxnXK71LWqOjZ7v+lAN96KAngKOijkxFFF/Hsl5dY
	 ZXtPSGRTXJQEpTsD6kNunVrBzIbGx5fV7pGu/2jsD4fxvd+7j9PYj74+yWPxHe1zDxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wFrF5Wsto3NEOQZHrgkpPTCdXKaESugugwpDrEwWynw=;
	b=Uf00hHtb4rOTxoPT6mBYCgVjri2xNnxIxPIKqozBZIHDQpbpB6L1Qo7FnyS9VjbvEKEQ
	 apFnVEbi29CYnSlFWgFVE+65ly/LoCiCQ2S8bGM6r+FBrx+JkPN+rUAK2LHH6i9nPFEjD
	 fML06kjK8Qy7ULIhngkLC0/8GviNw+GHc39UroWSxksHkyhiEm8O5Mzi4ufA3otslyAq5
	 TPNBWyE4j008prw0BmuInMQ+9+0jxyuzoQxDcn6jzRm0OoY+OgJ7D7/8UchkYc9sMZJjR
	 Tp9RPT6wr50v2RAubEgo7KUqV1v2cWn9gu4pbzsBF5c9b9gZwwGLrz3Os/7hgwOpoag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzvdv06Y;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F889606A31A
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 02:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F889606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzvdv06Y
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso59594155ad.1
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 18:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796177739; x=1796782539; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFrF5Wsto3NEOQZHrgkpPTCdXKaESugugwpDrEwWynw=;
        b=Fzvdv06YA0d5UfT5owc3vjmbmhG91YdIYfk7GUNnigdhhnCMs/2oh8hsRrVJZsQ99Z
         myF39zHYYRsEJPqyavICDS0mPGW7AMCqoGcd2/zW7DbG0R9KpUWCGoOAEXzgiBGUEQ6E
         cYpEbb6vf+gShBefekQNJknRjk8YZryi6WvC6oq65hFelr62EepnLwJ3O0l+Z7H0X7Ip
         Pgrdc5LepQfjGRGR5U9j2huMAqIsGIDAJZTWOCzTRBBHIbx8xXuR0czBA1Us9wDsdMKx
         fAb8YqHmTG2viXX4xKFC+VrEREZJd+r1FLZDudVe9eOjBSQJLMgPYyK0HwUoVL7ANZSG
         SN6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177739; x=1796782539;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFrF5Wsto3NEOQZHrgkpPTCdXKaESugugwpDrEwWynw=;
        b=ZQlyWlMKTKCf6W+/PZDq+PppiiZmhg38q/w+eKsMVUpDo73/y/2O4zUmEOsx//EgtZ
         mtONsi+AIIVofML0QIzjNYZjbYz/Y4HS+pCoQDxnr8NYPcc5n8szPHSO7384K8o4BElw
         6Pd9APxXibx/cw4Q5E2x1dXdSw9W6zC9mK2Ksm1t47eYeb6Xjtmj4IWX6O9y/OBUgk0E
         osNQL5go8HvfKRNQjEY0RHQ2Nl4Y8Agdgj0muO3HBkbFsnOIYUmoZs7Wde0QQvlhNpie
         ghWa5UfgvWGLlygFSgrqlZ58KQ/HrAmaUWnUhHkO8h2i1Jn+vu57hX2BQmqkHJd4sgNW
         30xg==
X-Forwarded-Encrypted: i=1; AL+hErFHUYsySMSW/WaRJcyq2Gj1Eo3MMmYUW/PuBrJ/DM+6KPibnS6VtklVRySydfI3ZDkbVy/O@lists.linux.dev
X-Gm-Message-State: APuU4Z9fvLLeinO5UrF1GIILFgTNyPeM2qODLgcLxUxqlhM1XRtEeiv9
	On9GlrpGrRPJ+m46WxktcQQP8n0+xutzOy7PkadLSDaHqx5tz/+osYYC
X-Gm-Gg: AZFdTZeTYpeKUmyPLofCDAgjQaPEBTQrHxMy3aMVKWCOn30yqZicLMxV5zh0KsCIN6a
	RzjORpOSZDwXr8f0mrkZZ6yjNv+afnxYplqNJoBlPJOfPFbUkueNrN1mPiSrvGBYs5vgDQUOvzR
	xb+mt75GPQH7x2hVkg5EZ3XVihtbIZ8vOilIUwpw1lGgg6MTyFS6lNAG+B9LA/73V235SWCCzAA
	GnSDd540WfDx/vjo13fBqc233UKDY5Pb+71Vh09qbNVJOHvqfLaikiI3ppyX6TwejKgEfMzt7t7
	crtdJymCZqA9VAM4pIBsspmFcCtmoImFIIVN8m7YsaBLQV6xFaa0OckGDAIVe8RtDUaMNlbWHiI
	eJBRwJU3gPdp2+6xU2revMvoaYLtpJJWGduRjvtm6jvhkvl7mZW6NxV82fVImgRM3fEDqh6xfmG
	C2w3Fv+h211lgHc3Pd1nKc7n9y+UcigqbBGrFArym4XBMGKfVKEZMtHCxld8xfkLXAfvWL/IETm
	xtZAYaOSHLU9Y0VI9QmdjWe3bBSaqJSa9n/TmZlCn5/tGED/VzhW3DY8QrkEqYcw4oR7vM/dVCu
	mRC2giH/UwlgjF7t3gk=
X-Received: by 2002:a17:903:38c8:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f03f20362bmr463315205ad.58.1796177738365;
        Tue, 01 Dec 2026 18:15:38 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f11770df61sm78299285ad.53.2026.12.01.18.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:15:37 -0800 (PST)
Date: Wed, 2 Dec 2026 11:15:35 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v1 01/18] ntfs: add local trace events for file I/O and
 fsync
Message-ID: <aw9_RwwsYq6jUVxu@hyunchul-PC02>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <20261201082724.1167008-2-dand_wu@163.com>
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
In-Reply-To: <20261201082724.1167008-2-dand_wu@163.com>

>  /*
>   * ntfs_file_open - called when an inode is about to be opened
> @@ -307,14 +308,19 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
>  	LIST_HEAD(attrs);
>  	bool non_resident, stream;
>  
> +	trace_ntfs_file_fsync_enter(ni, start, end, datasync, 0);

I think the fields should be split instead of the same class for
enter/exit events. The enter event carries an error field which is zero,
and the exit event duplicates all fields.

> +out:
> +	trace_ntfs_file_fsync_exit(NTFS_I(filp->f_mapping->host), start, end,
> +				   datasync, ret);
>  	return ret;
>  }
>  
> +DECLARE_EVENT_CLASS(ntfs_io_class,
> +	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t count,
> +		 unsigned int flags),
> +	TP_ARGS(ni, pos, count, flags),
> +	TP_STRUCT__entry(
> +		__field(dev_t, dev)
> +		__field(u64, ino)
> +		__field(u32, attr_type)
> +		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
> +		__field(loff_t, pos)
> +		__field(size_t, count)
> +		__field(unsigned int, flags)

Please group the 64-bit fields before the 32-bit fields. Since 
dev_t is 32-bit, placing it before ino requires 4-byte padding.

Please reorder the fields across the event classes to avoid this padding.

-- 
Thanks,
Hyunchul
