Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675790;
	b=J7c1yP3nc9a2NtdzhXUjUtYBOW+ew8WHgFF2+NHKbRzDHuj4QL4qFOD/P14dFr6DqPno
	 q/dY0xJGNCDYLaEUxPMVBLg0tnunr1DhG6QjlKt+wKenNMmsAW2aWfoIbf5WL1rQqB/m4
	 bchCj3iv/SqNbBsrHJFh8LG3WZAsIIy2+JftBWJVV4Hu8sakVGC6wzKlJEbKYZIFsSGWA
	 2WBgIurxPmZRtVtCu8hdvgARV1wnjFnvpjbfvovwXg8uWJNfbpj3+2k9kSao4ciIPRMQ8
	 261nuHo+TQl5UFnBE2guLOPjQ0r5c2n/busjgaOluXuOsK5Ri+nT+uzO7ma8anSEhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MRO3cr45Ed0d9FI5T+3TEdDSgJHdEFdSwZ2TlpT3dBw=;
	b=IMOhEW+wrqAGvu1Vx8OcA+ByiR+6APLGReNUVV6jEC0HB8rHrRSfxCxYydJG3aYePYSG
	 BEIiijfHOncBq027KshXnArQ8D8pz8s8Yuz9A9a1U6GxgjpzTcmKISwKQlJrS3zz19m2V
	 G81w6v6TB+C+3d8SnH6WHeGEj7TQZo/Pb+Z4o4rutyBmGdzub91eJoKIOtRLpGshA+evb
	 D22+SIVnnJCVye3qm8bsts9Zg+bo9harwDz2SYvyVOrCJSxQc5KaEQdryPHUKqzNUXZoZ
	 UoIdU6YccvY76SGBg12H3A3apKrgKYEYCw7lxnXowKX8i1i6QD6ITCbMhH+FDrkHV5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vh4LJk1I;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9614606A31F
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 00:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9614606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vh4LJk1I
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f776e574d7so74923575ad.2
        for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 16:09:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675789; x=1799280589; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MRO3cr45Ed0d9FI5T+3TEdDSgJHdEFdSwZ2TlpT3dBw=;
        b=vh4LJk1Id8Ni+woYXG+JX+MBOZgV+zzUvE7ImXnWBPrfRCTDkTooU9cqwT1QHUP2QU
         //y/tHoXeAQEU61Tgs1iqbpX+Dbb/YlczCgis2RX6KjvQDg6L2jCk5RDcZ/zQiGExlIF
         arG4vH7bZMSsH3MdPBIuyrVGTNqrnxDyd99rT48UnCRLr4fHGSlt8PMnlW+c5UpmgF4I
         EzMFZu6Gxmh/oK3oi4D03x54GSbbTxuMIMDj4YhenqimSfQ16d2XIXkS0tI8T5Prij2t
         GD3F7MZ4CoqboJjt5mgYA3dqkj4ylV09657+klRdiHvOTkeRnk64Z581ohxXMVFAi0ln
         tJyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675789; x=1799280589;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MRO3cr45Ed0d9FI5T+3TEdDSgJHdEFdSwZ2TlpT3dBw=;
        b=w48RNhZ/E4vZWEBd/8Bmm6FQBW6NPacgxNo/t3aTXeY+WvfGFn62+mIhGtVJsYVy1u
         SukYTb8uFIKfd2nHJVgzQsEQw540Y2KpT6JCIV+yiH2vVgeB9u2GR/xDlOl0bt+qbMzE
         BjWvpwM/JBxl1Or7hEBRx+Pg60Ag/+dDr21J9n2FjoUECNTcyaNPkdg9jIPoOzz/Gdrz
         ka8Y8rWJiOY+jFNFa2cBiGDDdJFvSXGFBjK807g62NVwQ+Tv60HkQ98PxOMzvoyxDiHJ
         2z1DMR3ipsb3D/bCmSYV9hSkz/oDmTroyBNsQsKXECBhM+x5UFqDdVvLoq8aDwjeDE58
         RkhA==
X-Forwarded-Encrypted: i=1; AL+hErHTFEa2x1u8178fGfkMrvFMkwUOU4aHOsyj3o/9tw+o56LK2iws4UvVOplrIaLhJRl+bXHE@lists.linux.dev
X-Gm-Message-State: AB4q+uGcOmAlfwOSm1TviYGZe6WLmpvSRjMev/v0yZoBaS141ThBQUPY
	90IC48IabbjxkQ3KzK/wkMhIqnRyDRfK2d+KJ7QjOu21THpx2yJkv26IONzqeg==
X-Gm-Gg: AZFdTZfI/qdQzmt6Obz6UuGdE8nu0qk7+1yP5LDB359Q76GrBx+ut+d3N5ZYzD6MZhT
	tPbGFn4e6cDFwfg3l0eXR3xv0tX9Yy4r8UdCLdaGjbVUApAl4bNOCU2xwckobgUCHTS6ENVuzxr
	VDcb2NRSlFmFohB2BWylKsETex/bQLgC+3w9nqqxEc9vj3QWDSronCiX04E8q8Qr0uLZo8sPY4b
	dBoufFKOlN8cfUu4cYxcP/YNXH07mjL9N95Oleyjr3DFtye4LLlSpoUrcdx1CL4HK6pf8Zm6/iJ
	0RwpklJenWFQqDMF8Gyspqf9XzgdQsqBFZiq7tjcnwLxBWd/iJIrQZb2GaNOXp6aWNwrmGVoTaE
	72V9cPE8gOrsdyz3tGN0dMaOvadJ33wQIFOALKrWhgmSKQDDusLf+2lqDc4CeVLHGrzPKNFplHd
	P4jpaVQJCwfBJucWbWtLhkljaOL2cMj1yBnv2eOSJd8YucHi+kxlFolEax0BdwhLOM7bNsPnctA
	nDY/wKwaqO3Wdx7n9iYd3Yat/viVHXg23jhdaRc1JoX8PG26SkbYS6DMYHba8Cy597h7pdwL+QV
	wgipmSdSNG/ozI+S2+obWpLzaMyX6le+M94kmtX/UZxDf0LxnYjklcUZnobVW3UcS2PvuV4kI6F
	RYhVD
X-Received: by 2002:a17:903:228e:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f771d4aa39mr237519645ad.3.1798675789212;
        Wed, 30 Dec 2026 16:09:49 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f749003e7fsm206332845ad.64.2026.12.30.16.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:09:47 -0800 (PST)
Date: Thu, 31 Dec 2026 09:09:43 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: "Yaoqi Guo (NTU Singapore)" <ianwalls0903@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, liubaolin@kylinos.cn,
	zenghongling@kylinos.cn, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: write $Volume again if an error was recorded
Message-ID: <azWdR-AQ2NlEIH05@hyunchul-PC01>
References: <20261230182325.3011-1-ianwalls0903@gmail.com>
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
In-Reply-To: <20261230182325.3011-1-ianwalls0903@gmail.com>

Hi Yaoqi,

> @@ -551,7 +554,8 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
>  	ntfs_debug("Entering, old flags = 0x%x, new flags = 0x%x.",
>  			le16_to_cpu(vol->vol_flags), flags);
>  
> -	if (le16_to_cpu(vol->vol_flags) == flags)
> +	if (le16_to_cpu(vol->vol_flags) == flags &&
> +	    !(dirty_if_errors && (flags & le16_to_cpu(VOLUME_IS_DIRTY))))

Every subsequent sync will dirty $Volume MFT record and write it, even
after VOLUME_IS_DIRTY has been successfully written to disk.

This also means that the syncfs() after the filesystem has been frozen
can initiate new metadata write.

--
Thanks,
Hyunchul Lee
