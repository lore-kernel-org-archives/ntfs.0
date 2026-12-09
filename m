Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803240;
	b=Coj2fbwp7E3hIE7gllgW47OCPdDxMzOvaVo2oMcA8GEMRwjD0/7fpF4W5VYz9XWBm+Hs
	 nkPntvrJDgmGVtKpJcC3tCM/JTNXJ9RhGR7V6P1y8DprfCSbfS73fflfXAKSNPHzDKbm3
	 e+9LmCQEOzIhPq0ReRr0mAEZdcEQJVTTzTqwsEGhdZgNdPzc/y5Pz+noIWByYyBLYNLoD
	 oY0koKEDkOXSWi/Qx+nSjKUi/8QDm1w3j2Hha6d+ruF4FKkFVkIE0H+2F6YW52wTJL1eN
	 AjtN0tTeXQMwmN8K9E0a6mIPQj5nrO96LLAoKy+5opsnNoxIGjoiI1TOVfyCxlrBNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zcOWmXwK56rbYxBU0EdUYxd6LaCVTdXtd8KZkd5snbc=;
	b=N8HlCHidzOFAbHx2ieZ9WDvYq3RCJPzAgfeo7odn6qw4cdv/10HmM9bisrhvqqH71II0
	 rmSOwtYN12Xqi2cRg/qaX2W8VWQ4VlDz7GvdowVLvL5GxZjVyK3BUPfBPZJH5r0no8cdG
	 FayZCwX4dYc4QRWthBnpD583KQJ17h/Cnbn4ODdy6GdDKDhUq8U8nysKi0e2A2pJTnqrY
	 rFIHjOEV6oNYYGoKAl0DixczNDprELx69n31LdziwjnyNC84ol1mACkJRTaDd3Rqv1dOE
	 H086HMybCxQK/N1jgVVfn5BMBgurCZcVKlPyu/fNvtI9i3sULxM4xXLzrLM0NIlU34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPpv5XVn;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEFB606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 08:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPpv5XVn
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so321209b3a.0
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 00:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803239; x=1797408039; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zcOWmXwK56rbYxBU0EdUYxd6LaCVTdXtd8KZkd5snbc=;
        b=XPpv5XVnY9bUteRHzPwEHhUxlCDDDUWTMLNQ+8T2zQKQqqJ0VP2sWFmsG03WjBFWsy
         huvqUa3eUFyDYYDcaEotRXGjrKaC2A4r4aCDT9FhZ3q4Pm/U1YVfPU6baFI5GbyDKcl9
         Vml9g3ck8qtOBZeu82DWK6++CehNQ2zdkfzBuCVSu7GD9zX2IvWOpfAAHkZezBI+ARKP
         ob+EkFhHWvdLyzSC5JJvLA5niCmva6a+uq2B2Hf7qyciPRTsnehe7yMrVmcoKKq27/cG
         h+B7wGIaZAhzTqVuRegpjt3RbNLCiYnzrPq8XW0NlxzkJegi4NAenyHaflev8fmttVgY
         flEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803239; x=1797408039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcOWmXwK56rbYxBU0EdUYxd6LaCVTdXtd8KZkd5snbc=;
        b=Mn7CL+jmir5tR7UK0952idGsuGULIYHiaHnyUu1fgI0g4U6TVsT5LiTIuFAMiVU8m9
         tc4bHe2tu9nz3F4JW892GQJ6QVQrAqcyFbN5+yfSM4bjbpSaYnCiWay/hKtxPFvQlzvr
         L7X0m4/9GQJQsRqbSGcLbG4Qi2UmbYskpw5La4q+4T6Qvb+WqKyFJFrkIqiQwP7oV4E6
         GEZjERUt9AIh2rjBBwchXHFVBh2b8CnQIB1k0VBLMR7ohlRH2pH15wsHA5p09nxbKka6
         YkkcxdvlzFQy+B82/+u9U/p5AsFTylFdgcrr8wOeEn5OmJ1u6CrJ2gEDyc4uduLSC6zp
         2/9g==
X-Forwarded-Encrypted: i=1; AL+hErHwDPcYyTEOZ78poF4cBQJ/pRAJNZHM2bp37aw2Jfs3HbnfQt/MIve6iG3Ew4j6bJiU+KvJ@lists.linux.dev
X-Gm-Message-State: AB4q+uG8UdqA2InjDprKB2GPWC95gIpp54qxm8N81bbRf4KHLaBCM3GK
	wYB+//DQozA2wSlFpb/ouIWkbu4wEM52eg+QeYuKOM62Laj3ZaU+Ho+cscdynIn8
X-Gm-Gg: AZFdTZdZpIsHSiM/uSdYkd/q+NwYKLzQuj7CaAnnEDVvqIssM/QlLZGaNf8WJYjNsFl
	WHVhOJ1zoMQboLWfAUc+Xv5TTso8R2UypGIGZn96Zxx8o3k3XETk+htgx1K33M7xj6W9HWMHM2F
	4wdlbxcQByTOGhwDzVhSVujYoecOOA2vbwm8sIilgQJ4zs7831gSRT6reRWA1UJd3FWsy+Nd4K7
	gAnprUkf+amieTYUB4J1h9FA+r9TQC2+6FtzSgncmVIxWUNJ+CBEu+RzJl/8FHmRe5BXjj/TT+S
	2i/3YdBb7q89Mok1NVRc02c2N9MmqKi2ni6oHicaLnTIGT3z6s/Iv+q1dP0TcTV0d46JW670Cuc
	BDNOG1Ti8aiP2FHLhBzZVtQrS/FiRpV+uYblYcxEhtyPn5ImNurqe1d6V0+bdQrt802nqXryUvY
	XwdQCy7DxeRK4wlxo16nPkTwHIUxD1Crn2cV8e/Lm0c+f2THnMMkWTyD882Nhjf31bFoxyASeeC
	Ri9ihYOeDJ+u5u0dI0BQ9Wzcc0c8WChWYHXAFdCCQSQ/j1yY/BfVIDJbQkprK9GhLK6oM1L0H4D
	Z8Tpw6jLklRU07W9qKFb8v3M4z4ATBk44fbgeGGawyWeg2Qysc0d1A==
X-Received: by 2002:a05:6a00:44cc:b0:899:3439:c8d5 with SMTP id d2e1a72fcca58-8e4fe91ae86mr2277518b3a.14.1796803239247;
        Wed, 09 Dec 2026 00:00:39 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed4esm1168365b3a.24.2026.12.09.00.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:00:38 -0800 (PST)
Date: Wed, 9 Dec 2026 17:00:34 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Dandan Wu <dand_wu@163.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v2 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Message-ID: <axkKolhnaURYLhSh@hyunchul-PC02>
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

> +trace_out:
> +	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err);

Could you also emit this only for errors or transitions to avoid
unnecessary events?

>  	return err;


>  }
-- 
Thanks,
Hyunchul
