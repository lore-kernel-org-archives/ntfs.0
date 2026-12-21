Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797832523;
	b=aNK06UdAmtoi3Y/XH5iP8FiPG01eUUowFQUCDJfWHYws+o3jTz3Dpyxoz1w1TC7cCW9d
	 MD96gblCbc82mYDd6WdsA/6jkm5aYvf0xtrlKNq9YkP+r2UorC7mqGeM1cuIjHTrqqy6d
	 c8EMtXFh3fOgnNCZzHf//s9M6xUTwoF9TnftW57ZvDxwO4+eoWfs4xbvQhX3J3/x362U4
	 XS5B29DO4Sdeuw9f/tAvBVWj8SC/tO0dDk2GiVNkRLcdNw1m04ETJZzIlbWwNV+c5Yxyv
	 yupT1HUgJrk3zPgmRtigSqKo+2IGHBy4xSuIXQJHpwnyKC67kJaYrhFEXaOTUhvP7Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
	b=I69bTnXPfggeu78FQqVV+fGgICk18hTQo8YE+qdNJlqzS631qL9CXSPaCCYRXyBr3ah7
	 6ZD86tfdc8MFUV4g4H58M1jf5fbZTBRA7FCpZV9+WVlULUaBH1zaPqwgIET1LH3XH1FnK
	 0BfpGAbwmDpfPiBLt+3I124s6LJHJ9c6TLCUHGEajjvkxZE/flIOUamS2yzSGZwF1X6Ib
	 /zmPXVOJWFhDNV0G1UEe6qNFL68LR1WrrQIDeA9TL023pFO+7j+h9Yz5OB+CjvsyVnnRM
	 5ONF1eyhrfsTfA1P+eQtDUASlAmWl3FnqYmXX1LUFkI41D+F19y7i57jQQG+4EySkCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5rWzZOS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFF3606A333
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 05:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CFF3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5rWzZOS
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c56afafe3aso2243695e87.0
        for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 21:55:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797832521; cv=none;
        d=google.com; s=arc-20260327;
        b=ePVmNyVq6LeMePF3s7Mh2OlLLWis007w3JRgJPfNSfViw1a1Q+eGZrmAzlVf/0TAQW
         akr8DMAjJg0ADwHTHZuhJz0J9q0fApISIzNUMlnltzldVjUk1rnKSc+FXb1LEuHCO/yt
         FveY/Cc0iTS6nNmJmieeOEe+FK4lzRGMXJNHj2KQswVLmg9EFixRKTaycOgcqAtLNDay
         M4KXD90fVM+s9czV0lt65EiMexmlX7NYbe8nZ/EEi9/E84iaRNtLYPD56A5BC6VSiC3l
         QgwwpKliDOXhWwhyEA28hGHQs51fsytad0qX9jpadj5ZTUfKs0Ypbvp0KTBlgX4HQjbN
         d2zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        fh=nlsN5aWl1tBZvE12V8Y3MDs6yJRs1pVIUgT7Qn2/t+Q=;
        b=j/OsWLliP2JstkX28P1mjHKKGu6M4Q91bMgOuNOERi4TaxgD4QRi2kKMsXUZvQ8F+J
         5YyrWUuafQi2JgG4nmktP8543MFmnAGaNhsn42Dmoq79zRcM7dijwj5jpG5s6CbVkEcV
         rJx5zuMmLGM2jgkmQjXZKssckHGSGXJ9LmpyQLCfWDY1jgQCG4arhHYdKuHpj3P2908F
         CngD0a961VDsXZoXh9y1zz+0v9hwrYkVMZIiaubcRNKbF6x/uZOYfU9qgguKvIN0m5fW
         MW32WEp7iIuxjFRkG5hyElLI1xP3CJAfzYRkRV1mCOdL3UcY81uhdnOCtfMhFS0HIMvZ
         KbMw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832521; x=1798437321; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        b=z5rWzZOSy6HrOk44r/Vm+qtGSkVt3Nev/X8zvhAzbouJ0PA2ZqCK4spErhC/z9/OPu
         uoMFEntMxGJY5BY791qhyVd70vbUbwmjbTP8llnLJhK+66minn+V0/nr8ryIdnvcRnVl
         cyhRiTQQ3MOntQt9JG0V1AXsKTm7WG7oBi5c8zcU7i7F563M9vfhQzrp1/Ht6LGi5Cb+
         XlrrzIsy3Em20Wl+OsLeiBq13PjoCuB4uSRiM1+b5WKQJCQbO/ZecW5XGaLif0oNpGC/
         6V8uRSCHqvjdB4BoW8z+nvKbgrXgYNzxHJhXYaWIEAx0J/okFHZMI3cbM/58Tfb4cLSS
         qusA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832521; x=1798437321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+I6ww3xE5xtnKRUiyzgfLC7fUJkhyWxY/AgExC1uyFQ=;
        b=JGd20jAsNaIVk3HI9IPo5QjkBSn8mGnEXSI24o0/ijyDQ3RjAlaWWr0nwRn7D8A3gH
         pnm+b2h/+MH3C80Wr0VmS7zE0HkdXePWX6yf8tH79kPWWQfAvypq6xFPAgIjxvPox8gG
         h23U6mSJ7Q3zt1L5kLtviDhburuW0px7vs2izLI8fF016gbd9ixl5kAQuoMSdt1NHvwy
         +y+9qPgC1tVOBDkiSbFNzROu+rSrM2Sl1PRn/H5kz5ZNdyqqmnd/4caOQf0el5cKsgGu
         hJy5s4IOPhgyu54xGeEx7dsmlEddI2s5ZlX7oVhc9MWxQOd9keH/MLkTN5GhQErWPlJJ
         G4AA==
X-Forwarded-Encrypted: i=1; AL+hErFpizxEVa0brYL6n6sUZM4HClveC7FglU6NtO/INMTJk8YtcCR/i/qNpkyqJGiE1oBd9coy@lists.linux.dev
X-Gm-Message-State: AB4q+uEp8aT+NrgBmgfoFZ403iaX7znczkJ7Udj8FCVcrRPzLqrcIRNA
	p/EDyYz1KwctXWvSXXvr1R2VfJ8o6SrXQOS8uVII6cMzsn4CqJSgnKogYXvhA+fNIKsD6ObCuDg
	4StVBhujIFutTZv2bcfHE+JhGN3kCLz0=
X-Gm-Gg: AZFdTZfHb9iFP4jf5hU2IP5FE+tAxpIoH6nVADJc9RNXqeXC/unNrfQfoSe+mWoirhR
	9YhLyb0LT7T5sKoZWWZCrfnoT2Yz/qMPgIVLDe5Hdux/z13YF1fCCP1/TRKz0Ay0g7m5Q+HTeyH
	jtr+HEkLb7ZXOk0eM1u7TShmZBkafShg0ro+b/bV/PLleQBL9EIYMzAdFaWSVYzZYjnFw4OAItz
	WJ2K9mZjAgH2sxDJ10tl2aMzI0oQr48dr3Y0RJCJ3kMBssLIGYz9inFOT/LnOrVf5LHntvWLqPi
	9ijzWg+nT1jf3ZyWikxS4kB9pGLe1sge213a8d+gGf6Vy7x++Jz5nR6zDlUoYtdMdeukNWk2aAY
	+yt3LvpmvOruo1xC7joJHZM2JDkSI+2Cb/px3LFE/7Q/SggMqk5jVHYp+/hizm6tXbEYqbA5R9U
	d9OYsQaVxAbWpbcaxVD9tH36cf/Lga2nXjExs88FMy46n26sALIQY=
X-Received: by 2002:a05:6512:3e06:b0:5c0:a67:e7d1 with SMTP id
 2adb3069b0e04-5c580a2a242mr1220753e87.12.1797832520396; Sun, 20 Dec 2026
 21:55:20 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221012820.74133-1-evanfengff@gmail.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
From: Hyunchul Lee <hyc.lee@gmail.com>
Date: Mon, 21 Dec 2026 14:54:42 +0900
X-Gm-Features: Aa3M54q7_MhBcvm_PRPqY3vJsSSoDddLRQQhJULp31kieWsifFF_lMLs9ZO_pnk
Message-ID: <CANFS6bbCFJjwh0mRHTOM5ePHyXTPa8pG8y2i+06OfnozSDeyMw@mail.gmail.com>
Subject: Re: [PATCH] ntfs: check the new name of a hard link against windows_names
To: Yifan Feng <evanfengff@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 21=EC=9D=BC (=EC=9B=94) =EC=98=A4=EC=A0=84 10:28,=
 Yifan Feng <evanfengff@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>
>   # mount -t ntfs -o windows_names /dev/vda /mnt
>   # touch /mnt/PRN
>   touch: cannot touch '/mnt/PRN': Invalid argument
>   # touch /mnt/good
>   # ln /mnt/good /mnt/PRN
>   # ls /mnt
>   PRN
>   good
>   # rm /mnt/PRN
>   rm: cannot remove '/mnt/PRN': Invalid argument
>
> Check the new name in ntfs_link() as well.
>
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul
