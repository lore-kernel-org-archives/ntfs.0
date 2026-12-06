Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601146;
	b=qTXimKPa0ILhQ31a6A54lDdCwRkifP+4ZW9WMkRldqiy7/BCD+rvUTy8DbnG9FoaH66I
	 R2TaiJ8uzPdCIPEQm2qIDq5uLn26NxdsVKlxODq7Jw9fI7zTxk6JH81PuIEd62EF8CP74
	 9NK1gcpJlt5BGj1bjL5QAAKdNuXviuYLmCxGogKsWXtF9ZanDWK+MWjOzThB4m3xXoqZi
	 Ro9jnRZELxr9FbKi4s14cOZQJM95mHsjViYkTH1OSehNoNQT4/RBR1/DMlWiqRimwZLD9
	 Oa5flaIawDd8hIXIO9cl0fn87duCWnreGM2XY5RHunRg585Dpu/nv8kX6JNLQ//fdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=piGPyxW0ZgQrV3A/ZI3/u7WrPlsn+ZfuJcYDsZepykM=;
	b=xjVok2NmvDdWE5ZzEshhI4MbE3IHDCtpz1qshHMJ0jrsbLdElwCH8iuHaoVYqEAbGeG/
	 Mu+Ju29vB0t+xPrMgSkq37ym32wwhpCEvSU0Yr5FZj/w2+hy3+yoVA81ryYCXmxA5fXWh
	 0f6v0GiYR+5h0Oqwu3w24uO6nXGq7fyULn76ugIVmZZIEeiVJvY6/OTcpJVcrjfttN2tz
	 sEi5keHKyrvqkTC5c2OCTUXzzWkIZU/ahCAAAdSr1ZeNZqspQHmr3dgNq/beRAyu2ksnP
	 PxJ1EIQEAQtnHggKJkjEfFAQQrxH3/yEtQISsBepZBuyUJ12aYl0Lk9Hx+uW2IhCU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VZPE/AqO";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8871606A321
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 23:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8871606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZPE/AqO
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ccca948203aso1307231a12.3
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 15:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601145; x=1797205945; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=piGPyxW0ZgQrV3A/ZI3/u7WrPlsn+ZfuJcYDsZepykM=;
        b=VZPE/AqOmnmKOlMHYWpiL6ITaA6wHEJ6rhm+KfQFL3sfIjWtKGvvvix3JvAzZAD1TI
         dagVxK828t7JwzYyyBdj3eIahWf1Hg/iqtXx0aY0qmpw+0kE274zi2xbd3Jpl7LSv+qv
         jmRpqPipOBBj2Jl35eO7sZ5UeNX+CpgG7s6Q3zCmzE4YLKNxmD9Nh3deJOSU91fV16Pc
         OyiIJLSheWCn5xO83wMiWFDXmSHnLLwN1FNd5D6enL5ItYbk+0HVBsvwtHmoeg+kLTed
         0NL9dpErXqZIknXimK0vhlzxx2KKnNgs9UO/fNnoetmyxvJ7L9Jf704O1RujgeXYhW+d
         4xbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601145; x=1797205945;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piGPyxW0ZgQrV3A/ZI3/u7WrPlsn+ZfuJcYDsZepykM=;
        b=sgmBEQ0TBjgXGWcoWpXB+Z7qZa3kfKaRyO+4n7taMsFsSD+PHLtIeTFS/CnaaD9jxW
         aNpsfgLJkbtZEgDcZ2mtOWm5tzxiwYWxxpxYKfqGB9/Dzl0Uurp2Pz5/9Zm3aTfzP/59
         JGNvJYwbEQZDx1LCT26CWj5HHgfz4+lO9VucG5ri0sAZxvxNhm3xM2ChyUq1ZAnp9KD3
         b/3siCUDddCDXN8DE/l5MTeE/yyov0CzWm88mdroTjqjbeUFE9eIaoKFEDeY7I50nJyw
         HMFn06AFEv42B8WzMeiV4krVyN9Uv1Ty9WUqZNUAvxC1dzGGoR0zDweFFkaIABprAgGv
         hknA==
X-Forwarded-Encrypted: i=1; AL+hErHHtFzHujtWqarr4r0lpGIbSDk0EPBQDrA0Ww6DwcwIZ8r3qiUt8TDxgygnPd+ll18F5NpF@lists.linux.dev
X-Gm-Message-State: AB4q+uEUD3stiP8O4CWOAn/kJHs0BoI7hMiynEmblE1/K20Kuiq9ayb2
	tt8lmXNKZsII4TBQsw3OsuKYHYiL5Yq6dgbJlPBGI7o/Gwb8blxFFziW
X-Gm-Gg: AZFdTZfaRMe9qZutBr3OSn/4BNZIAsFfR1Uhji0vxCPmU3BE7tKvpP7mzSHaiYSA1Hp
	7udVrqovCg7vluXXVdflTeTI1f7NrbQL3mI/qjFyEMswVDUngoGqDfUzJv0iTfX+l3NmdcfT1Cd
	Vqvp0Da/7Y/ez21xvjSS5uHDPWHxw5puUBLYU6zCfeWn3y48jywBU/bGVlwcC01nBljkCnVYMgP
	D8bUndnRE60bk4aB6fQTqXyNaga89gD7vahTEahcswEWG66PRdVeR2s/yDi2ppSb2ueJ/OVeoDl
	O0iQuWJmrNZ3RTEjoVuhdWy1Hhmto7151OVNoLOz5B41fcjS2XSnh6Gxcn9fE7Q4zq+aaXAl70S
	JBxrZ1X57i8aZYZR7+7KpTCdloRgfZ3W9oPU0GU9R16yOTZtz3wX2i5m3zMFx6sANZDvKNlXyTV
	27ArsXZWj0+2Dg7zSIcfslJE7IaD9YcRQk20i8PMynQvj/CsbApBcVdZBL+XyqVcNOABvKe8T51
	piVjjp+hxfcsZI5jvekHa+FiyX3eEVyTl+9YSyAv50SsZLvs5r4ny9PqPcKJYL1rfO9QN9JxqT8
	D1HgX8XAyWwn/Ejlm7+ONX6gQa1Wdi1PNW7PaLFZrnrSbhKDHGOdHA==
X-Received: by 2002:a17:90a:d607:b0:3b4:7cf:5e5b with SMTP id 98e67ed59e1d1-3b5e0652b3emr6613096a91.31.1796601144956;
        Sun, 06 Dec 2026 15:52:24 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm19049497a91.16.2026.12.06.15.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:52:24 -0800 (PST)
Date: Mon, 7 Dec 2026 08:52:21 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: liubaolin12138@163.com, liubaolin@kylinos.cn, ntfs@lists.linux.dev,
	kernel test robot <lkp@intel.com>
Subject: Re: [PATCH 1/2] ntfs: fix truncation of the attribute compression
 mask
Message-ID: <axX1NWuHQOFSa6cL@hyunchul-PC02>
References: <20261206225007.21604-1-linkinjeon@kernel.org>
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
In-Reply-To: <20261206225007.21604-1-linkinjeon@kernel.org>

On Mon, Dec 07, 2026 at 07:50:06AM +0900, Namjae Jeon wrote:
> ntfs_attr_open() clears the compression bits in the 16-bit attribute
> flags. On big-endian builds, ATTR_COMPRESSION_MASK is 0xff00. The ~
> operator promotes the mask to int and produces 0xffff00ff. Sparse warns
> when this value is truncated to 0x00ff.
> 
> XOR the compression mask with a little-endian 16-bit all-ones value to
> clear the compression bits while preserving the other attribute flags.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261204200749.M5KLEwCb-lkp@intel.com/
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

This series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
