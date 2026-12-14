Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229476;
	b=1nf6KLbC6ZqlITFcXWmj5Q3IH70Wpxg9ApjCfJaweYyqiQZGzRFLh2VSWR70qdD7il8r
	 LG+Exc2tM+jFJl4gb1qrumzMYCu09hGY5rbHQu/g7wMGHaql2zV/j6ueghDIGdae7cLaB
	 B5n5ibzaHICYdhJBNsbTULMnvZNTYOjtU2iYyh/6kERHicA4Rfq716CS8lHnPW5tY6gVH
	 /AIpRBWayw4tNE+uWWxFYR2EnkEHhEe/EVwaMSjBte4FO/C1G5VDwjs7CMrSJbXB/yggI
	 hPdRD6sSR0wbmwH8Isb7iNFJFbU7BARGJrjXabc606qDrXPmU0cHpks0feDeeVOXqTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zMFOfsUim0UVm7G3400bZiVR8uFzpTuZkt+4DkFLXLI=;
	b=KWge6jTCrZThF3or2dpxuNc9XSGCsojG2DbblXkpNTU2UNGKxK3PJjfILKat1PCjg/f3
	 vbjDA292C2fPpgRmg5+keIsTSnlABJ2L8PDyFMjYPic7jLxObZWNoo8ZdM69qmrYmw/Hp
	 0ZdMcCcZylRu87UgSPrioivlEjO1QFTqfvxk0XGWz2M1GpcDRuy5kOKW336/uHui1o4kE
	 8tqoiH2G+bsPoWebW1LHC5Bf/QVrbFl/ehOKdXOuqjJ8/qPYGnDXTY3E8MkEpomC4UMdd
	 o1rryTtbcyGgAmAmKOxM9PfPY97E9UWVgv5IpA1+s4FtLboHiYS81W1aew0QTbr2QtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQdWlq0F;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4D6606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 06:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQdWlq0F
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso1311108a91.3
        for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 22:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229476; x=1797834276; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zMFOfsUim0UVm7G3400bZiVR8uFzpTuZkt+4DkFLXLI=;
        b=IQdWlq0FzS7HffX4x/Z9b8m4EobMfvGXkOpI3YClnV1uAdo4kr3bTMSyH++m4uF8JC
         /grwyfV7AGL8fFyyCVTyqnzp5K980rhzNSTwr9GR7i3M2L2hEJvqLbSAYnQ76z6OKrBt
         bB69qbL2PwLMVXphy6YcWmBLGxl9A60JH/EUPFVGXypwBjaLTbW+UymAPHc2azluoViw
         eC78SZm581QfaNVoLF9zzOY/deMtV7kmU2TL73UMEjwRZH73sVd1Lz4o+gHq/RNpzkVK
         Xnmf9mwrNTdJRsxStHK/BiK6eKkBoUtd5mG1RtAYr5Xjs1uE3xSIBk26w+yScEtBjM8t
         BzFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229476; x=1797834276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zMFOfsUim0UVm7G3400bZiVR8uFzpTuZkt+4DkFLXLI=;
        b=gq17VVHYIpOGM79rUBk/cvmmGn2RJGAcrIOgGTqwxs0E8n73/jXdmbSz22kkYg1TbG
         uhBsxuX93ebH3bLUpzJwZrNG/fLrzLk5zTupU0Zu2GQo6td8iY8HpYY3EUWknO5foKX6
         DPdLiPNGQQlr3ww5hfW/ni06JH6bN1BRbCN7hP9QJcdgr6uAajTmlw2kVh7NbjF/7Ocs
         zjRXICYsLXMNIrUW62q+THekaQ+gEBCB0d56hy6XJNpcIjELnZEmD/DrITA0gCXIGtF7
         eCUnQwbw5ucfyiDsG8esdbGMjP9Q5JIxxi/QPGg5FJQf3F2kfJ7EncUbB3ckNDy8w1oQ
         orWA==
X-Forwarded-Encrypted: i=1; AL+hErH7lr/Dw0HVVFOgpIDB6AmHPJOvx2U0XcZQFrHBocas0CE3W6Amb8M/wQchROwK9zLwiPCD@lists.linux.dev
X-Gm-Message-State: AB4q+uHzplTkIx+hWpuT/ZJxhZdyqXaSMuUJYQ39yAovIJ3Dp4HQK/9n
	1NwTVW2UztHVes5FWK5nrYd5YR5trVXv2cmPWnl+iixNoUBiGzzwJNW6
X-Gm-Gg: AZFdTZdi8FQ9GzMKfrZKH9FWtUvQruXr0jYoJYZexvNJBuydGf9gE7XasmTECMM4gyE
	rVeIq8cNVBG/xW3lj8OWqqd9HgEqUBvOOzxn1q2rNLkVgIQG/RDmW22eSUGiImDId8N9hXoS5Ex
	1kYqjsLXQXLMt2u7XauDEi/D6LdSMAIN9VrPb6oGAq0RogYFVs66+1I9QwHzwjr0SI/vaWoRSrz
	3tBVca4hwOi6XOi3gP2ysT7pcJv9b7aqATeI5gd8xPDOOrrh6ubGUHPxjW/ru8OfnQKM1Ud8m3Z
	IKp8aRoIDINiEHrffSD/nWRpBGAbFfYTr+ui9ntvvQ3CD972lSXYOKnQUnAs3ko40qljpqpe89Q
	ZpD3DmMHmE0OwSKH3MVJKQ5PKcwAg/WYmeDrgtWDHjkjqpQ41rLfct4Zs7C9PJmYf1v4kh7UA0Q
	7cwvIuBPzIevVtYlDK87PFQM35Yf5AvZZLd2xansge4DpZA0XHabvtrZao/bpoDEOjNgSaNj200
	krmAPhRaQS0LdHWCLNuO6+2w93TVGUhtfJHYoIks4ExrYvL7Ged7WUndZmhhFRa3/ZbloWKQOcd
	AWt3OuvN4NkZHnPKr8vEw+wwIVMDKzr/1h2WPeoUZuJHp5F5tEPkzS5xc8Sf8h8KPDsqdpxRF9z
	Gwfn3
X-Received: by 2002:a17:90b:270e:b0:3b5:728d:2d1b with SMTP id 98e67ed59e1d1-3b8e9fecc5dmr3880778a91.43.1797229475586;
        Sun, 13 Dec 2026 22:24:35 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c8d99sm15347462a91.17.2026.12.13.22.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:24:34 -0800 (PST)
Date: Mon, 14 Dec 2026 15:24:30 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Richard Varone <rich.varone271@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
Message-ID: <ax-Lnuo15od1ZhmW@hyunchul-PC01>
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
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
In-Reply-To: <20261213025856.1980788-1-rich.varone271@gmail.com>

Hi Ricard,

> Commit 43d83fe1c083 ("ntfs: prevent modification of $Extend system
> metadata") calls ntfs_is_extended_system_file() for every user inode.
> Before, it only ran for a file without an unnamed $DATA attribute. The
> function returns -EIO when the link count in the MFT record differs from
> the number of $FILE_NAME attributes.
> 
> Windows volumes can hold files that fail this check. On one Windows 11
> system volume, 179 of 5,000 sampled files can no longer be opened. With
> errors=remount-ro the first one also turns the volume read-only:
> 
>   ntfs_is_extended_system_file(): Inode hard link count doesn't match number of name attributes. You should run chkdsk.
>   ntfs_read_locked_inode(): Failed with error code -5.  Marking corrupt inode 0x25 as bad.  Run chkdsk.
> 
> In the six failing records that were decoded, the count is too high: 3,
> 3, 4, 4, 7 and 9, with 2, 2, 2, 3, 4 and 4 names. The cause is not known,
> and it was not checked whether chkdsk corrects the count.
> 

Have you run Windows chkdsk? If so, could you share the chkdsk or Windows
event logs?

--
Thanks,
Hyunchul Lee
