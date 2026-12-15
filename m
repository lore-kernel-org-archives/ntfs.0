Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301390;
	b=RYVlqZZ8u38gavzMdKzH7IA3kD3YP0R9ze+YXqb4/qRm8eMsMe+UdwiAJuTH/5lnqy/O
	 t/p4AE+H+o/k35seR9i96CiedSVxVH9f05UDC6IAWM6W0xO7frRPSxoE0Lk6tQFiP0asl
	 M2UbdRJIofi+Aj1AArqwardJeT1u+RoGohwYyxQpxnpztLT22R1rdPR9pabw3NXVedPQL
	 gU92mb6ULkJQTjRfJ8jZMsT7XWv9a0D4g3BI+xMO4KdGNkwRFcIsQuhT+8C8pKFmavK55
	 Ci1yH/7RJU+wonxvxptTEr71aP9ZpW6VamYQxuh2LAYN+nLCu+tvnvCVbzuFlgsBtpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xV1P96NZShNhpHM1wa4+HKBu+oadf7GGXT7WOMCeEJU=;
	b=d5SsXv/Mq27zjTKGRPmQW8Sr0kLsagVlnx4sp5uURcGMI0x5i6FrkcD3mfpG/yMm3yI+
	 jO3ikvKNkBsi38rHEVFwobgD4/eW9Oi2aw35cqshuuVYgP3KcKGmQwLPhTotsKIKRDccN
	 rhDlGa+Q6PMQBx4HAmniFKT3WxcAdvI1euwDDw8CGndYW+htRqDrvJ7DHEBaqRoKmp1b5
	 bNii/lqfxebNXvUefhlm5QsKwrRq6im7d4s25yW5GjT9l0mYSZuo//J+1vY+YWBabld6C
	 Qhlurb8pnXYFBENdXDmxSsWV0951KD7tRw4EZm4I01kBqPs4L+cvZkp+ZAUnXxnZYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEV0DQrs;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4C5606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 02:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEV0DQrs
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b324c772so78090a12.2
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 18:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301389; x=1797906189; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xV1P96NZShNhpHM1wa4+HKBu+oadf7GGXT7WOMCeEJU=;
        b=nEV0DQrszJ3wJdhfGxIms0VejkocFgYVxm/PptWO5NbBAP4I22djMmILqlywBvprmY
         L8/xDONff/XzIM3Cm3H3JMIdJiYnIWumqHLgxnQvH/1KbEZYuYhqWGIaYqTy1tlveo/M
         GfuOPe+VSqkhEgXIJwAZugSS3ulASDZdQrsxEXzGT4R7cUSoNXcXVD0ENbRM9u86VNba
         oEmcrAYL/YYccdwcYo0jFQrOulZP1MIHBM9CuWsMdM3dL2qX76xWdziBlZ1IfaVzwpi1
         CQgS1T3vRaKg7Z9ulqpVeNCEmYSVIDiwPPBGXQkmFzTFrl2zkcUBitKoObJB0/2LQHbe
         VmLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301389; x=1797906189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xV1P96NZShNhpHM1wa4+HKBu+oadf7GGXT7WOMCeEJU=;
        b=bQNdsVt1CNf9NeJh6XVYkxtQCdlgEWzz7gOyhi59digB8kpyLdTlEBj++F64BkpXJc
         1y60s5PK4KQPynmInUUSnFRkHjHNnJv2sFSrbF5lxkGoCzro8zc7SNVumOX/WbSv4ZV5
         uj4zUdk1usFGJWZh7nO2Y4tkXPNuN5k7470YmXYfkxoed3Wv3sSr/T1NUp4hVOejdzYQ
         pAnx0Jgxl4c4GNygbYYgq+Iy6WbdEyqb09W8wnL7Vh5s0TuW4Q8rOjSC+Xk9ozFZqqC4
         vX1QV2gRYIC+iHwkL4Fgrz+1r693ai/cWD1DG5+ga2soa5P+KvMJpFcs3ObMzQK3hhah
         n84Q==
X-Forwarded-Encrypted: i=1; AL+hErEsyOk/yk44wZ4EaoT6Ppggj8BpIGH9fJvtvxCWbcb48d49kHI9qJEwCCWjiMZ2XUXrlaOc@lists.linux.dev
X-Gm-Message-State: APuU4Z/2NgtctzxSJvURVzC+///FZEnmLaJKGsOClVjMG3l9iKVZ9L+9
	szYO5MHZg37Wa3kVkp/bqjmDveQeCoIVBG30QfYCAUCvFWxteQFdQAQM
X-Gm-Gg: AZFdTZfRmxCkBaHaUo8rIxqKtt4KYq+F58HMnUnWn8iFzXvlG2P9oXTvcAa9MI6C3SQ
	K64IKClED8sfUstc7Xul4hNKhov8knkuBnxtzUj7li049gYdhHXr/y6FusJ42PT1IiHmoaljYOp
	KBsZZgS31+YXnvs7jPyvmTI2OQGZMP5jIF9r0zkCEitWrVoAOaisH05yl27dlgk/1Q8DNopwPY1
	JQRKU1IeEcLBrSB+kwMD6Lwm21AxiKneoxc3BJHoZ9+HksCNx9mCTrae0ibBE0Rlb/L/kVoTpt2
	S7+Y3oZQHkAY/rQx0nmmmycqOZ3I6kS/wgV87tyLaS5FDtxFRJKapyb11MyVakMmRo9PnVMY1zZ
	H5zcKHvhC/F8v+18FTWdKlnO8F6jyBU3AOp1slVoWFF86W3FVdSGjWg8kL01yKO/yXVRpn0yVcK
	/smj3/RqyaCbV3pQg2N4VLm6Ez/yTeUtlwY6dpxf+lI4QMWxelXwAMLk1GJcLQNzCig8rsRCuzw
	n/nycScT+0DjtT280qWbk4Ije/OuKYEX35x7FmIEbh+6osUY0dpqyPJ1+l1tlJw3omd420nokSl
	j0hUrna6umTjw4j3fOKTLOLFeKQF7Zyf2yNv6QCkk6LJDthe7ZDbz2Z0EILR
X-Received: by 2002:a05:6a21:e08a:b0:3e2:b400:2b04 with SMTP id adf61e73a8af0-4234191312emr7835785637.45.1797301389014;
        Mon, 14 Dec 2026 18:23:09 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8446447sm47673a12.12.2026.12.14.18.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:23:08 -0800 (PST)
Date: Tue, 15 Dec 2026 11:23:05 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v3 14/16] ntfs: trace named stream operations and
 validation
Message-ID: <ayCkiSStLLZSFUCn@hyunchul-PC01>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-15-dand_wu@163.com>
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
In-Reply-To: <20261214053715.1367049-15-dand_wu@163.com>

> -	return 0;
> +	err = 0;
> +trace_out:
> +	if (err)
> +		trace_ntfs_stream_validate(ni, err);

Could you move the check into trace event definition with
TP_CONDITION? This keeps the filtering with the event and
remove the extra branch from this path.

Could you also apply this patern to the other tracepoints
in this series?


--
Thanks,
Hyunchul Lee
