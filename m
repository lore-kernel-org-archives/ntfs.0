Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803315;
	b=C/eFlJ1Mhl430W4H4/dM187wjrjsHD6dcGoR9cPNbEJRhMwrDtROSIt2ShGVIXhFa/Z0
	 q+9R+nu4F4fpGGDYgEJrGiMFzxJfDQquGPuaHag0JXawJaekiOptDudzIs7lMv70LZ0YD
	 N4c9cHJLfnoWY2kVWdKAeX2X4lgFNLecZ8kGOMSTC1HhzOBId8jmkawk5oe6h6U+ZLS6i
	 J6+R/3aSq11Xtyb+sya/+MMofAtlFB8KGWtdUgGllGzOySE3p1uFbTas4O3GLcuauQS5u
	 0vWiNiZlV0C65qifABFs1K3fw9ifhGo3/SS0l/11VZ+PaMWC1zNRO7Psb4428i2ztQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
	b=PM2Aa8LQQ7YGxRE8O3119+opD4P7wfqNY9/Yf7qPs5CgVI/rNNk3aNQrfHehhsps9Me3
	 QTscpyXgdBMI4sYvGj1eLMrexIqbHvWhqsGN6iB3UYozU+isDzsLxN7uUqZgMWo6Md5vh
	 RAhUKQ4su8qt3k2eW9hXEl5PG47Efh5Kgz+pIslq05bYWLGOAdM1bB6PzX9d6EnjGfViB
	 z/F/WOAlY6AXAEY9iMxSMHoqnJJscZKuehdpbOjdfpxX8E+ZqVhvwUyPMKG2f0/hlC1Nw
	 fT+ohxgMIJLy7BzsTBd83NF12NGQn79kdwPk8Pcjyk5NwE4rCwAYoylRJjzl8mxsiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohCDmk4X;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24994606A684
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 11:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24994606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohCDmk4X
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so3618062a12.0
        for <ntfs@lists.linux.dev>; Fri, 01 Jan 2027 03:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803314; x=1799408114; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
        b=ohCDmk4XsOu26XPlsu6Q5IsQBXG9+aaiWbGAI9w5i4kOHPs65syxXZO3rxhMI6ZaQH
         ECdcOv9k3R7drfhP5MMMvtCTiisWwOMPsQJBTUIsgRZSaxJ6QlRwdbUdhULIE8judrUz
         /HuuvO05EQiHVKTTCPQxv+0PgD7UE2qz4coIioqN83PH/O5RqBDD1KBfJvA+Tuf7kC0i
         21dUZBaqRIeSMIEnItcu5iIudnxjusk82SPFjxSXuRkq5SdS7cTX+hPENuUcjXBE1Rv0
         GUuH4ObdegwMilp8t/CPxgJ8YHT6Ops8zs1vwBFSpBgrmE0KhF7imvH2WFDRyf3+J9xc
         iEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803314; x=1799408114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8sFBp1+f/FpEmvb/keo0z9hDpj7bjmDh238JWOWnx9Y=;
        b=Q6orPZgeb2YybqAUG3gXp8QAKAzfjBhQmukBOU3iluG/xOboMdPvqHQBRPRk2FkLwO
         dW1lZ+cyBRxczdpowif6p4wNr75eMNdK3GocOQheUdJ2x2bPsjbEYxDecEonX+mNF2GI
         0qjuOCy9pvdytTn/RxbEocJu2ztXvmbNgWJRf1WPQi/bdHfQYP+TQ0JexcrNGVzTqTAf
         HrwIZB2VkZzgtKhbv2svruCUVFcz3qPj/RzqtGDqYlXsgUuVJrUiFsijD3/gnjigqPu9
         3pD8uRB8LVyXN1tlhxlv0bwPtFGT8bIjVC61kQfA85TlFvbSlRq/qhpmHeoo0TZDeE0L
         4acA==
X-Forwarded-Encrypted: i=1; AL+hErGkhtH5JqrtmnZ7o2uBS+YoGRHlCrrH8m7yHcqSvxUGJwX2SpEISfESl1tBovlRs2NSRV2f@lists.linux.dev
X-Gm-Message-State: AB4q+uEn9KxSwHFu3Qx6bIcs7WEnMOz6Ir+AdvrDek3GEgaufBtHmE8B
	Lpd9kzYy8jExZE+RSGBVzummHNWfXtBXy6oXuBRoR76xnqts1s3SxKGM
X-Gm-Gg: AZFdTZdDMgcdOyZzYDa0qNBvrYL6D25+slVbAG2hLPpCuT7U+oC5dvCOM1E6H5tRlyu
	5DpS0a6Yb8scwa5/LZNyjx44Td1BBLIgyhk340V+EVpO8AcoNjJSyndW+u/xIwg7WiUQIu6JzKI
	l1MCw/FeRr4fDDIyShjybOqLR/RBni3a01KFELfeCsZBpoGl+kCpm8nmtjZ5uLmj+GneIFkAQRw
	eq+cp6+1TXMp3QyGNT4urFmiITLgEPIdXSms+Y2xvXnIMh/xn2SR0J+Pl3eEWb/foWv+gh8zPzy
	NLwVLL5JE0915ubirTMhlCJfG09m5ROIAqtaGlCslpOdmPImkVhnk/fbw2gkKW0JeNuB2THjXgP
	HXXiH95W4EGB6qMCjWVMjaRpJCESdnX2uUedCruTd0xxYb+eEdTRrTDGIwGzyDpIccKfeI6yMTJ
	meNn8WutH200P5vg6P/i8tsULSNG/wqSuq1gRmsh7p97YO2PdU6mGIA8JWekS2Yn0hp4E+2jea3
	dr9/VYSoghtUxoOsIhNYnlFDuIbfdkXbNeiVSp3USPcNlOTTIrz4vyxEDlMoMtAclNoDgTrjLME
	0poLYQksBuSJepEAczc1dhLuSEiEVLp0UobDsuSmFpn8KU8c0WuuLtfZwnntcjOeWnn3Op01eiA
	l+Whfpn1zsE/Hei5k2QLtfRR5
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr21794851a91.62.1798803314193;
        Fri, 01 Jan 2027 03:35:14 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm66477689a91.10.2027.01.01.03.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:35:13 -0800 (PST)
Date: Fri, 1 Jan 2027 20:35:10 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: dontbalabala@gmail.com
Cc: Namjae Jeon <linkinjeon@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: refuse to change REPARSE_POINT via
 system.ntfs_attrib
Message-ID: <azePbt8Lq3Qndgcn@hyunchul-PC01>
References: <6b366992.afee3263.5784d.7508@mx.google.com>
 <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>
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
In-Reply-To: <6b37398f.2d239900.2fb1b2.70a0@mx.google.com>

Hi,

> +	/*
> +	 * The driver cannot create or destroy a $REPARSE_POINT attribute,
> +	 * so the flag may only be set on an inode that already is a
> +	 * reparse point and may not be cleared on one that is.  Setting it
> +	 * without the attribute makes ntfs_read_locked_inode() treat the
> +	 * inode as corrupt from the next mount on; clearing it on a real
> +	 * reparse point leaves the attribute and its index entry behind,
> +	 * and the inode is then classified as a plain file or directory
> +	 * with i_mode taken from those leftovers.
> +	 */

As Sashiko pointed out, some of the details are inaccurate. Could you
update and simplify it?

Other than that, looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
