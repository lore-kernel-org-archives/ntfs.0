Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803214;
	b=uColaaXHtxTyZ24X7K2+tPWCvEQqhzd966TxREEWcef+AMVVPhdIThsyM21iSNzyRXU6
	 h8hBKvuU3Eh7S1qhGwhRcooI+Rh+1eBsGzkEQSt0kThUjq78rqHo2TGNc/EU8nwqqYnIc
	 n//X476AG3T5f0EzazNM3GFGQZVRRw18+Hnvdt3vVhV1uQgte/RTGulD22rdn6QR28+sU
	 BlLzk4xlFZbprQ0gt+C4wPXO9WFOvXivyBmJdL+QykP3EwT4R2ekJHw22xzzp/+jdVEMZ
	 gRrUTQuMNIL5Q+cHDNFjobtvsMLbU0k2ZmjYwmhz82HqrHUcqEWPGFLpmQmOyRUL+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qLX+CC8GSWewtG7osCi7osbdQIlpgcXpwwYzR1aTYf4=;
	b=NCQtef0R/sR+gVOgZkSmHgESbbHYTbHWFXummAI/em47O05DJsRcKzIRq2s3QsrJfCQp
	 dhLnmBTIp8m7PAzPvQSTmrmBYEhJuB8Y9oe1fG1P5aeKMyaq7wFrzDWckRegdbzHmQaKt
	 j/sPBWvY0fRW1i6rhJpNO8593mUaHOp1yT38D0S7ggSLYN5QjJv6UVzqvdRHGhm04zmY4
	 88DUQi08n3Cmf/97U+pwav2RQcQHs63d4e8RzQfRJ+n6sIfvW+XV2Vj8Wz4i1Zd3f+4aX
	 y3b08Oa3h8vCbJVTNbquYBK8jpvgsmAJ8EslWQDvwcEo/3sf2+Agr3QBRKR8iHJJkOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dv36kaz1;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A6C606A32D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 08:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A6C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dv36kaz1
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce16016c6faso352317a12.0
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 00:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803214; x=1797408014; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qLX+CC8GSWewtG7osCi7osbdQIlpgcXpwwYzR1aTYf4=;
        b=Dv36kaz1XBE9+AefNwohoHcX93CFZlM0i0bzU1UWn3ioQqbYt46dfGZNW/cKer9OFt
         fVB0NZJ0f7E9+pr0Vgep6xp0T2Yo1yA+HTZpNkdjh4CwXEEYi43rYzylpZMH2I2ZMyT2
         wfiSeOpaQ8ujmq89k5a5a0bUhLXcrJ5cQtPXBXk4dw/J6gx/m/Biki9EYowuqsn47n3l
         YVq3YEBYpVyobwmYCkWlUDZ/oumgKNgxq/P09Wzv5KI0zS6cIRxnm7XWB8KJEFwMZeDo
         OymYSkPrTkkA0/ZQxJGd76nDw+RrGkfWKZ256vf/7fZNiYW9l7F6XTCuuUuZigTrnvXK
         Qykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803214; x=1797408014;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLX+CC8GSWewtG7osCi7osbdQIlpgcXpwwYzR1aTYf4=;
        b=qrvDUuXXK6RgUv3hSBauv1ox0GXXbB+7nY5jPp2x5rJGjQ2qIwJznVDC6chaCrOaZ5
         Bno4/hqMu0DF1LaNvzxlO0ZnhIob5L0b7R8M8ED3d88WNbw9mAyUhvd4ZX9xxVfzP3XM
         k6garbkkE+I7NsUvfigMF9QmViXkd3/XNNfj9jVDgnXdMsIroa8PFefmskiaO7AUqxG9
         VcIOns8iRXVTgZav9SBFvOg7UV3xz4D6VWuTs4D83KiONP/Qsw+q4XVXJA2uwWTqt5SO
         D3Z8vMp6/pk3VlbZr03jCZmR+eJkJHU07JJV7WWf7aLR8HtdRagH/IcXJt26xEq1Gs3y
         36Qw==
X-Forwarded-Encrypted: i=1; AL+hErGTfiqM6NKInjEXlFXchyvffl3BU+4tc6pw8Raofq12euG843GIG+l4+2TR4A80Xg/CHr3R@lists.linux.dev
X-Gm-Message-State: APuU4Z/bYwmhHPTepvFVE9VNBeMIQZ5xvqpIR8tcD0tz5gK+OuA0QAA1
	oPzcxabnEtI3i8XOmPju7tcRSEbCbNkssuTV2toQLSjzTVa/YpYp2QM/
X-Gm-Gg: AZFdTZdzD0DYwBvAFlLe36eX/FL6DEsJ04GzC19Z2FBNbsJN3YsHdt50qViqXBg25da
	xskSaI1l2w901yWw4uUTxIkEmXkh/FOY6uZL66Fff7ChWxwlVKDeXx4wF+OpWlNjCdTUFxhOik+
	UEunZRF3uNebSHM0Om0DL2avRosuI2Q8t0uo1rGR4lSeL1lw+O6TIuGI8ce5o9cHeqvoWJ66c0e
	oVTyaAkpaZ1E5iEDzkmgHsndWBJC8+inxSGpK5NReIDc5qy254EmfDMn1R2eejZEEy296s+l2ee
	8m9CprJo5HaohyJ2GofVL9yJ4QlEQ1YgnxgdNkDFx/Y93tgdYd1m7c9ggwKhbZQQ6ehcJHSjEIg
	cm7oGns4nonA3uo67WBJxco9qFUU0MuKQUEJoO71GPLpRk+RdzRJaxodYIPxSc7vTjYR+GARaNf
	ZHHP7nmWnH2zmvam4o5BKj/Y/8EGdvYGsqzCfyiiGIK8iuQhDj4MbQIG36X0EqLGteqfvhiF9PX
	/vpChpJQv/K/EIwRxZQ5U4Wd1838WX+fi1H9xb4GyCaNwnI7/R78fkQA8MFQW/GEeDy/ozaASXs
	X8H3lUO3hl7sdNg0ujfl3iJyuUlmWUb6eh8bAHuTHzmpNsyODunMWg==
X-Received: by 2002:a05:6a20:d48c:b0:41b:ac60:59a0 with SMTP id adf61e73a8af0-41c5c7a319bmr2084855637.70.1796803213584;
        Wed, 09 Dec 2026 00:00:13 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17949c806sm308466a12.18.2026.12.09.00.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:00:12 -0800 (PST)
Date: Wed, 9 Dec 2026 17:00:07 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v2 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Message-ID: <axkKh4Z2xt-R7Ren@hyunchul-PC02>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-13-dand_wu@163.com>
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
In-Reply-To: <20261209023610.1469006-13-dand_wu@163.com>

>  /* A global default upcase table and a corresponding reference count. */
>  static __le16 *default_upcase;
> @@ -430,6 +431,7 @@ void ntfs_handle_error(struct super_block *sb)
>  {
>  	struct ntfs_volume *vol = NTFS_SB(sb);
>  
> +	trace_ntfs_error_action(vol);

This duplicate trace_ntfs_error(). Every error path emits two events for
the same error. Could you fold them into a single event?

-- 
Thanks,
Hyunchul
