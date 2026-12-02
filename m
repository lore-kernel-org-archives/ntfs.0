Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170203;
	b=zSVxFlG9hra2wnEKASaIIJaKlkT15IGVIBj10qV4UyrdkvEmzRZ6FWiUv+JAE+9FmG5Z
	 AMloHvpj5biB9KZcYLv4ZmMs0bUBo2pa8flOD906Rr/jdGxaRq94UnA+5GT/sskN2/D5h
	 cxnTFPBAnTZ6U0yFlgDmBLT9yE+EuJGOlt92tE/iEgLMTN10Vq3UPsx2Xi4mRl5/CxgCV
	 rj2BNz5wfIzEEF73YkVj5Bik3I8k/tB5U0FCZfQ8i7nK8Yhlq9Xqy4FXpUssYyNPuvivj
	 nk5nTB1sB+0D4B2WJ5r8q/OqOR6hqC9YWjf3RM91j7tUS0vPRiP+9sGrRgJne49Nbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tvXAVtZ1/++FUqJHjDTaZDvaQN14X4trtHnx7w8DNXo=;
	b=qelmhuSqy3JkofmhxeaJGfKeORz0pd92eiqW5qSmor1beoBfShY5FGqSpD0w3fT9Euqj
	 ADfU+J1bqqfm4d6JKVtzMAjNZXIgYDY/a1DAVUm1xW2F+g/1b1HOR20lKpJh3eaen7Ql8
	 qvmYI88FB3jY075nH5jkTzA4n86mTyqyu9kLgiDPfsdLm/HbTwiym023KlIdnvr3EE7hZ
	 TdnxrQ2TC5vUwQXUXg+iJFLPAS497KKVsKoj5qceVv47nLyfqQL5Noc4rUbaGhGxFq6+O
	 da8smwmomA7fcZCbQBfvVO9lJ+Nxe0YDzrmhK4er/mfmJ1TZJXKD6T910JljhsaQ6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/+Atb1X";
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF101606A323
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 00:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF101606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/+Atb1X
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc758830601so8891126a12.2
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 16:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170202; x=1796775002; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tvXAVtZ1/++FUqJHjDTaZDvaQN14X4trtHnx7w8DNXo=;
        b=g/+Atb1Xf5CCfvxjl5v2JqDNOluD10lgOzY5m9YD1a1SCIdkBA7yETCqMKTTSdWYKx
         L0yrYxFo+wuVtZYBsrYYH7VgEH5kOxlzC+WPtjoi1QvrDt6VavULn3CwMkoGTuSdtB28
         1ExU3lqcVVr8TvBL3Q9Yjr5r3oDgVariTVx0rGP23Uq/7loCs3I1PnRfXB1DSGYutvtX
         oyQDwkMBzh9axbiSdVaroZ40jiSqqqjrVquAnxt23HYUVNCF+DMFfbZHii4ttv2ZKrMk
         Jj2MnG10BpHC25L/zVhqKBRrrQ08AhMko1MFcvWm8XyaQx0a9L0ASojKj+36n2QyyIfi
         Z32Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170202; x=1796775002;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tvXAVtZ1/++FUqJHjDTaZDvaQN14X4trtHnx7w8DNXo=;
        b=2l1hB9bVfNG6zrcgdenRNGhjCKFNymaPltSbNu5snx9bqZ1drX505D/9H0KwVg0F9P
         G0WYbW7Y8JA6oxNvI6QPhKUKvH3LfZPbFAJQTdTN7wQuB2q1jKCOuYy/P8dfL/sglbgj
         bnk3DfvkdA/iAFtF6J39197VMy6Ro2GHLtENPUY61WuoVKFxp0o8yqfYuKd8oqPJbr6a
         KSlFNsiCzuGAUn7h4MWhqvG5lVlmSZeE2XsZjhK6DB8TJgX6BSr6sY3Jb+82QWYW3wp7
         AsqJEDkikOEBkRuOLs9brKgZ33FeEukxJK5+TAMVlK3esOF4m11LL8KjmgwnIXCZlH/9
         N0zA==
X-Forwarded-Encrypted: i=1; AL+hErEPk5XiAxDDsBds/Yn9SGGT8AWWFIoCI3isYLP7DFl9gvIUJigSpPJp74OBkGFF31xfDE1/@lists.linux.dev
X-Gm-Message-State: APuU4Z8AQPRGemKG8GgLw5Z02bY4UkC/9leyXBAK9aHqp1i+O97cjSlQ
	nhtdGAYKpJHr0Ry8WAiSrEElwxvbBmWo/rMo8RvVLQwcXIZDECP8fEWK
X-Gm-Gg: AZFdTZfHqXZAEe/S5siltWT9JnAqAtQsTWnbSBkrpmcApXa3lc9NTsmqOlFZt/6Wkse
	ZT4N3N+Wt8N8lJLZUeliuAJ6Co1aNWWsHwYlXBibKZg7i3DXEysPQtKTKEEno7cB7Nlg3Q8COfu
	674fVVzmZaYolTTsSJE9XhBytIbhgdycvuYCMxrBTTRzFeGuEmJ29F/SwOFQJt2eePbZP94rlox
	ghHstBiIKlhtVVI3NQjLTlKmo7E+U50ZOiWuCFHeN837svv/EPalnn7JH7No3ljCBOwtLUW/ioV
	iSGPf0L+3bwGnqjDSoYCRTpeZtfWlcnvDZ27PtRsbmgCecaNbdL2fxJ0MmET3KnH7U8oza9t+VQ
	DjPh8sIZe1hYCQaoSywiv411MMIMWY3GOrcABhOU9OGgsXaBgC861rSQHkQ3zCJkJDoZiPyZngZ
	woiCi7KrSC/SKz3M8CYKqDJ++efx6FndGnaKjQu5/iwrwswRzwxxBwAKOMeMgjGyyt/r9KNa9+g
	21l3nPAiIhdG+A5wTr5zXqWY1mC0UA+pp4WNdk/qZJ6holVFymbDUGSLz1qlsPUMQzRAjKwZv0F
	oVErmj5Ys0Li+QtpuMlaWJv8nKpo2Ppi2sP3q7Q=
X-Received: by 2002:a17:90a:ec86:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b41c9bacbbmr41067733a91.66.1796170201959;
        Tue, 01 Dec 2026 16:10:01 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm61617190a91.3.2026.12.01.16.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:10:01 -0800 (PST)
Date: Wed, 2 Dec 2026 09:09:59 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v5 1/6] ntfs: mark the record dirtied by a resident write
 in iomap_end
Message-ID: <aw9h10sSQyK73Gnq@hyunchul-PC02>
References: <20261201111321.747420-1-zenghongling@kylinos.cn>
 <20261201111321.747420-2-zenghongling@kylinos.cn>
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
In-Reply-To: <20261201111321.747420-2-zenghongling@kylinos.cn>

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index ce916707f69b..920a1aa917fe 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -691,7 +691,8 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
>  	iomap->inline_data = kattr;
>  	iomap->offset = 0;
>  	iomap->length = attr_len;
> -	iomap->private = mrec_ni;
> +	/* The record can be an extent record: let iomap_end mark it dirty. */
> +	iomap->private = ctx->ntfs_ino;

Could you trim down comments in this patch?

-- 
Thanks,
Hyunchul
