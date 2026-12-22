Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797906381;
	b=SR0AaNVey3UtRVj8xumwbtU6iJ/KlknwpZdGJIH9orym83FKtuG5RGuTU+K8kiVQQJIA
	 hyRGc38hF4CWV4fLLcNLbwEiD10vHw6Ryv9TXaGCUt8LxQo2WqyVoY7G5Wk/ICiluyEY2
	 0W/8tAOrHRlSeBof3EDYOdMUda/imLFHz9TG7EChbaE+ZpOV/O15zh6RactGrZOW/U1dq
	 Di9C7Q9EW21yxOUd0PrSc5pWbo+o7enr9JijiFgPFafxhvcvBCyhCoRcJTmyecRzM2gBz
	 jaE8PTKe+as/WFVuQcIPm2epXpospiHCJ7G8/2MT1GQKIWJ/zqJrQe3rNsggUheAKgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=c+AQ3R9owxSeEiMnpAKexvVmDJ33Zv70paJP9jKj89I=;
	b=Gch0Y4CrRm0xxDWpSeMCtJc9+YUSNTd+stheTEN1RD48WdWWdDbyBcQQ61+dku4iDh8K
	 5qCAPp95lgqLxzb6H9MEB6QcSGhUsnSITBz0oNhQOuHG7aJ6Rhl6pZNT9PUSfnM423k/G
	 oY8k+MUqvNzECiNKFXT/XM4zXeRXPOQHl6/VX3QrPCPTSMVzEJX/ZvX0nYs5hn9GUjf/9
	 ypJ6had0PbFMkmMnlHBRrL34RPhjJLou0U2Eh4Ljt5sYzxvkoR8XyxmBS/uXGdpCRkO7S
	 Ye2p+LHtaEjPL82MI/QIqXCUCrjswif7QePCU3T6o/bvnlC50FoTkNwCtVfFgho8m0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1ySl5kz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639C7606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 02:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R1ySl5kz
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b324c772so136576a12.2
        for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 18:26:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797906381; cv=none;
        d=google.com; s=arc-20260327;
        b=OX0ZV24X1Sk/3CeqzOZOgpQ0MrJs+n3fyK7F9WL4b2lu5WI7nUflic3cXfiY1iEivt
         qMPwbgz/QankbIhMAHacFfOAzqUKuZph5PBU2zU38+/9d/ejF8py0BgwYmNwb7r3xi6I
         2VhMV4N+0uZaJwzWHW/VD8k2MgzOJ9VZ9Sauqcj6rsejwCsJR2crRHtlJRKgAaa5dlTa
         9tQY5W3sUONqp0rHRoaoj3ThA98RxoECWJGKzacJxtZZkp3BYQ4DVRE/V2fAG+G3hRwK
         5H5UG38s5IqHNFTSePHWwLDoCtR517OzDB13ZCCTCbdS5r93oJ7CbAOwz/VVEOLPX79M
         VfhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=c+AQ3R9owxSeEiMnpAKexvVmDJ33Zv70paJP9jKj89I=;
        fh=5lcmNdvAip3XCeXnb6F1mTgbR/lDhX7kM6EWe1WDcQc=;
        b=PRf++yKniVunmQo6HZw8INBz5Kvd6VfDk6hEJdblL9aPnQvRvo1rLIOAwK8iwaU/f7
         laZssNDDQwO9jr2NVC1pLTiawc67FjcrTU/iTHUn/FIWYCqaw1MWFD4vjYueoR8Qmx9y
         8cLmcxugZ4+pAzKYuP1065Byqw968kqXAL+8yl2ZddJ5nVW7sDiMG91z6Durn+X46owz
         L+BlYBR5zTEneyucxMdIpxCKOW6F5U56E+BdG61A0uvXBEy8zV38+zbndBwdKL09pTWM
         YESueo1j/Oxh4nwXhyxWIJD+T27Ynwm5oLriwvE6B0LgBUFt2lgu8VKdHRzKfZa3FLT4
         w45Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906381; x=1798511181; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+AQ3R9owxSeEiMnpAKexvVmDJ33Zv70paJP9jKj89I=;
        b=R1ySl5kzJlo8zKa6ALe9gc1bBcAUcHic/nW4hSpvb//eZ/M59ts/9axsoM/JGCkObp
         2YvuZjMbdY5/np2ndCoNxEWFQ8ULitQ5P/6PmlyqXRZPlTBrdLm/rrVYg/N4PwMs4JjE
         8h8lLI4ZMJ+G8NVSyOLE42okNOFmJ0pryD+fCOjNW+K9xahQi8dE/Cem1uaYjeG/J1NE
         Ma6A7m4W2U0JNszmaxY4DhhNtg9eJWSfe7r4hNk9RgRS7VwnhP8Aj8hXyaA2ow8ftinN
         9+la7W1KTAbjHH+l+8y16b7udSoWrbMeOgA2InCroFXleRtSZbeUKbYn/5jfXHup3FXy
         z51g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906381; x=1798511181;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=c+AQ3R9owxSeEiMnpAKexvVmDJ33Zv70paJP9jKj89I=;
        b=VFRLTtodWLdRRhv/tgny9i1PwYwZz4rDnECi7htzRApwqD46LrUgA6URHFjFKF1pkg
         CmlXKyM3mt2EU9kLsPUH/v8wg0M/VP0x71htxwRY9Tag+k4BM4nFLT3Q9Tp9ZupxdD1W
         aeRhyhCYcoKIrci24dr+JUDDM4vxiCiDVYZGeZ4KOpy97sxsv0q8MA8B5tRueFz2asTX
         XwXWwhg4enrtaseKIdQw0a4rSnXgLmih4PTGEFuH3QPAn0S1NQ0Mx+xKZbI/6NtwCNhk
         rsJlt4uZusO6T4ypBus+0Qm/cJf1TsHC0jgNEhhzqWURfOnCx2KnsP2UyoVi55vZon1f
         FDRg==
X-Forwarded-Encrypted: i=1; AL+hErE7gHX6dnpNmPXaZ7hawy44oUc4iXnShFBC3uXmrrRd6LsTtq2z+Fu+gxaXH5Q+BwOAHSmx@lists.linux.dev
X-Gm-Message-State: AB4q+uGoUXbVVXB4DNjyTBt8BDUgv+GnrDyF9Ncl+p8jx14PF6ZGigmO
	PrQHNnUqJk0BjuPQkLjSBAqY32oBsB/YTcKokI2uMFEfytHUZn5w7EEeaVUO4bHu/Cc1VQAh0aY
	mnwdbJnD7wzxJeRHqb4g7V1mehgI97wQ=
X-Gm-Gg: AZFdTZeeQWmB+fPTPUQo+jDMoerJG9QChMo6bUom+hoBqyrjdV2IIzdwgtXErUP3Z9f
	tsRKAwmAuYgKZL2RQ7x98XOT2I6JITpa3+3MMQuDguXbfVsoOj6XmVJpDq2Ue88yTZEKaohpBd6
	1b+tMZINS3CveB2rrcqeGZLXyUC4893QubfFXaVb3/Vw5hqWJSaxOFGRoweBujYMJX823f8bn/x
	uhl9BcaiduYEsBqJEvIPcQ7jF/com7maSVXhsESMU09f8jAl+vs7SPpNaycN/gRrAHKSOR9YKmp
	/7b0vSOAiZrlcblYPNDA7qd+CaUV2Qvcv1RFPGiF+RedVPO0mSa/7m1tzcUyy3nlFVZUQA4ZSxB
	yLTci7PwBsNA4y+FpoJxGSHmVb4GcYgwhtOZwMqgSX8oUj2qj6G2/zT5yjhrsHDl1bhXRLcb7P0
	EwtkezTlqa3N3I9H6ayOxa7jU/zJx4ow4x+VS7Y2g=
X-Received: by 2002:a17:90a:e7d1:b0:3b4:fcba:8c57 with SMTP id
 98e67ed59e1d1-3bbbb4a15a1mr549830a91.20.1797906380570; Mon, 21 Dec 2026
 18:26:20 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261220051805.3370732-1-rich.varone271@gmail.com>
In-Reply-To: <20261220051805.3370732-1-rich.varone271@gmail.com>
From: Rich V <rich.varone271@gmail.com>
Date: Mon, 21 Dec 2026 21:26:08 -0500
X-Gm-Features: Aa3M54onZBFUaWpozS2T1L0UIdwPMufHLZjp-6j5nfG155hII_AWiT9aYWiJ2YY
Message-ID: <CAHmmf9ggGkk0ScZPxWq2NdxgLYCqASFODpubx9DadSHcR=uMug@mail.gmail.com>
Subject: Re: [PATCH] ntfs: map all extents if the first one has a single cluster
To: linkinjeon@kernel.org, hyc.lee@gmail.com, ernest.borowski.git@proton.me
Cc: liubaolin12138@163.com, ntfs@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Ernest,

Your patch 10/11 fixes the same bug as this patch from December 20:
https://lore.kernel.org/ntfs/20261222-b4-ntfs-compress-fix-v6-10-3390e58438d8@proton.me/

It also affects files that are not damaged. If the first extent has one
cluster and more extents follow, truncate() to a smaller size after a
mount can replace data that should be kept with zeros.

I have a v2 ready that also covers the check in ntfs_read_inode_mount()
that sashiko-bot mentioned. Would you prefer that I send it as a
separate patch, or do you want to take the fix into your series?

Thanks,
Richard
