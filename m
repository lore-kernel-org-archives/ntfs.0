Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177798;
	b=HmF7BMYouuUolP1Z8SSASX2088vVnPvzT8rGC07i/ryCEyAr8mNukmbnVI5x8Fe2CAnR
	 xpBXi/mpHHTouGYSAm5oxQzDUTAaEla/TToSGFFfQYRDYH+1DU2JY5WriCmrkxl9L9ZT7
	 lkHqnZlXGROQhP2TFuymngNG0vn5HLrosuwWqXaUPAaAhpHapir+iRCMIBjGoWxbvZKh8
	 jPdEs6JfIgTqvjcEoTuwID075DceS2pD+8zWottbKWxbgPDOiML2qVopJ13LngCLs/0au
	 CLpDaSHtVu1XwdgWl/mzIotZmYa/9m65e1Y2zJGrKK4AAmd7uxt7IfOQjezROsfzbpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MNOx/zVsmR82eMpUQr5xv70bw6GAWtAi1UHR30/Sneg=;
	b=Y21XtFFrSy9+2Se4tTnfcn9tGaQ35iQBA7h8b32zC5vPTmfiR8+Y5a1ddZfMl2bROXNR
	 GMH5ZwkrHnD91jTEfMPP0dVQIO1Y+EqlB2am/VZwwfsx/7RHik6fQXos8hjoxb+pQ9AZn
	 TpqPj9Nrnb0bKgaXzvUSQM31mlJAvixxH49FNkmQLXlUZXegNXuwemjC4eh+BjdbZpuBq
	 t/TvT+pv6HI9g/xldNvDKtncKEUx3dyjs4XA0w92juURVXBHp64WeOZIhcA82j+Z1NqRI
	 S538HnQ0cfCITLRB4812Xzq+ijX63sjEERrZnw3kJ4tiHGiR+8c5EFhAUf//Cjhb0oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2WkmSZm;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01151606A31A
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 02:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01151606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2WkmSZm
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so5639011b3a.3
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 18:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796177797; x=1796782597; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MNOx/zVsmR82eMpUQr5xv70bw6GAWtAi1UHR30/Sneg=;
        b=s2WkmSZmVX4RX+T/0+e+5LZuZdpoHsBpKcM5gcTYj+6x1cNPYhI4qzkvtpITGSqWHl
         sAeUUzvuXm+t72LMVj0ZXggT35Xur0DddZJ9owcnDlazlln3KXfcUHqQuwalg9GgMSmB
         gfX3Q9stsMOygs0lGUmk1oeh2O0UvsE/QVVk8Dm4mGKTdUfeiGMOGFz89zuAh07C3fDN
         Gnuaxdkh2vEL5W17R9I7m9b0fZiAd9LOdlvX6P9tHQh4KnLmr/lN1VjASdZI5i0ZkHZj
         7NFipOX0CrU/kGhXLtptB2r8hjzIYT6UQdSLEzHwpnkKyaDy1DolbJBFu5briWVGENQq
         aBDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796177797; x=1796782597;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNOx/zVsmR82eMpUQr5xv70bw6GAWtAi1UHR30/Sneg=;
        b=ZgVS1bja+C2I3nyDYEdu6PyRh5FW2DruOWeRbjVOeqtC5TizprrdOMF/MP0sr5ZT8s
         lOpA5u98Fb7VnzIEaq0fyBDR9vBGEHIWTXpc/g1rebcVAOO6L9NImMxvh9GAV0R4vHhf
         6dFjqb8FFH6RXPKI9/GlcWzrsg5YPBCHec0fPgXgEgv17Tq0yeOMpPJvCRInvbaW8HBf
         cTnc8M8fsZYIK/q0TlLX+75IzC2WJmIKaubRTsM+P5L4jqz9q6F5qpyKYXWFeUgZ8qI7
         kxijAgsOSEXOR3uEt3n7QwXOji4QXEXFN5So7w+nqq/KGQ5C7+XN9oFyE2QnG5ZdHOgW
         HoZg==
X-Forwarded-Encrypted: i=1; AL+hErGQANfaA7zrSIf8lJPiCjk3TV2rDg0MpLZ9CnUBFHQfEnShyxEq3di7a4bvGSTloMjLCj8S@lists.linux.dev
X-Gm-Message-State: APuU4Z8Ys0zU+CXLQzFyKWgQpscjzICgkIAaBXa+yE4PyaTNiPgIHNdj
	CTRFB4SbpFBZRQAh6tUilchtXyN1W6gX45NPn7KshDnkLcsOaOYe+iWk
X-Gm-Gg: AZFdTZfsd6ZHvWrkTjVROblDFrYj8B5MvIyFT2mAOakEJX1n7bRbXbl1DXQbAoc3EWR
	jvqOmTaM02/vyvreKmvml2WSdOqZER2PF/7ZDLl+ree6/GeQgNzy49IhSOKZZ/qqiW0Vd/a5jlE
	6gnzq3UOfK6DFEn3nMYcwUyg8Pgqg1IMunhcXRccYx9aZcQ/aGO7bksmOgmCDUxUSxzLAcPzJlg
	0s4XjD5Xq+XoZyaUivU2PErVma/U9V55zOdgi0r9vhLXx/QiYTC9eEJs/AyKAGYPJ4WQcoDo4gt
	4JcVw51VhpyC7feE8nvVe6bzW0ZrGs2h7B18GKCYq+0ImyCY2wByjwwOaFRTonsmp9iMJ1dnleq
	S/U0fLOTQv2UDC9e5k4NYyCmjN32l8MziGyJyyPoJvo2frFjQT41oGFa+NPnLvrvMIuHBAoaA5d
	2/3r2TQmesU2umRMoQj1mVQ7zEqd8rSqhpgC/kEqiDhrRsoj+QoBqnS9eYD7UZwYlXqgAIjF0QS
	eelwSBwRa+aOsdSHdmLWhXDk/Jei2q154kuwZYSE+nACjVJbIcc4iTIIZJjB69BWm1MG6+LAdME
	APmAPLLmZnATQNvvXA==
X-Received: by 2002:a05:6a00:4207:b0:88d:8074:1a7f with SMTP id d2e1a72fcca58-8c87bac53d5mr32496559b3a.12.1796177797153;
        Tue, 01 Dec 2026 18:16:37 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e456a7sm20835939b3a.29.2026.12.01.18.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:16:36 -0800 (PST)
Date: Wed, 2 Dec 2026 11:16:34 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v1 16/18] ntfs: trace named stream operations and
 validation
Message-ID: <aw9_gtYdzup5bkq0@hyunchul-PC02>
References: <20261201082724.1167008-1-dand_wu@163.com>
 <20261201082724.1167008-17-dand_wu@163.com>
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
In-Reply-To: <20261201082724.1167008-17-dand_wu@163.com>

>  /*
> @@ -620,6 +632,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
>  	}
>  
>  	base_ni = NTFS_I(base_vi);
> +	trace_ntfs_stream_create(base_ni, stream_name, stream_len);

Please check whether This event is missing for NTFS_STREAM_IOCTL_WRITE?

-- 
Thanks,
Hyunchul
