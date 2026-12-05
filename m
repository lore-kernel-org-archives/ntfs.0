Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506985;
	b=KR6dvt5pgB1bVi1lKsWdga9OMu4ii7CBx9PVom5GsjQVwWxl1Rd8WzV7JIMeFUl1ozYd
	 YcrBI/juOU4cNk/afE2+d0sUwpmtCId4qwPCpWPx+h7YspR1JWPOTS1NEBvfLocuktWaI
	 60zfoAsBNFuP5BbxEs4/qR/pp3Bs1ddtUaw1YsS65XueNhzJ/DDIUZf2SxqqQSShEasVW
	 P1U3lKeMf8a4M3gG+c76LRc3m9jBkTwWfOdmHpU0GzZBRImhgxT1y87jHkv9Aok5DTCfT
	 gVIMFU6lqMOvWdPsefjjkH9tKYJGhJJFbzVAYwekfe+WCtvLQoueMHfAP+QSNOjZdtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=QjGO3GRB0bVbuC88oW1bxOApS36QPPPVUeqcSSB6yeE+FEKMmvJFPDoFfnb/XaphvNpY
	 Z7916LmUlH7Zo/ZRnM2UnZbKEUoyCx86r4HPOIVfY9CMqHdBijEZQTx/N4OnkQuvfe4Td
	 +di+v55uHp7k0x2p/uEJkIzyC/kPiCyb8XLhCE/Ume7hRxVhysivrf8F0Zd34wd0F9FRr
	 zGpWBmQI2LTtcyCLoArxO2V2ydA2YhlEe+OFwKWz4kpgQubNjsqHFqlpZIGbVpizOnJx1
	 m4ZrfihNeP1QHgK2OJB7RFLuXpOEWXkgb28+grOBnZDzN/MBcU+c3CO7JT7NaalOgSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S02Hrczr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E65F606A31F
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E65F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S02Hrczr
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2568215a12.2
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=Xqazs0ZREtIcbN8dIsNrKmn49X1vFoQrLazuzd/3rPHMdfiUK1q4yGss1qfp8IhMXV
         EZSCqKUvaH3u2Otrdc2thpWJ9Z4c+ieYNl2xtb8Jf87ne6acmx9YQt75+YdVa7W7cC0B
         Ru6TNvvuzf1JnrAC2+2/ijBsM2JttpGNI2ne9j8A4vjbLVtzG2QamERpQrt42aA6TJp4
         MmVIFxEJDGtK8wAOEvzVGq+34OqW2bSGJ4n3wqE0e+fNZsfyVxpQt14MoNA3fCXyCNWg
         xy7WqauoGE5d4avrSYE6RM+k9J2iczvBgGVDPt0p6NMWgZHcWcUWngTZrHcm9tZV+66V
         hKEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=tLUYIRZVfqiWWegFW/QUR6xsoIqLeRZcD2xlAw7Zjuw=;
        b=MEexOhjrYdu6Spn8KJmYfkjBU1BU6m6U8X5JlOSuHRUn2VjbmoRz9i1zDRfzI+u3UI
         KoBNnYKpkQTwelq406cXq/WwUriL6Sf38fz2ohVznMmTFQjb4xSaYMv2woNy+kiM0LAj
         thql01pHdBOfTjcJEK/NzxXe1VajZU6XnwFMX7kiCBbp36ta7qHi2/GZhtGkZH/PGYfn
         VEq9RfFcoTfephYIpEkS70nFelTfya9MVGDEjMUjVz+MUzAypa+dYm1/v85uGiDHqHWX
         vigRP4rxLRnW9HSSZTJ4dcGwEFfSUJx3dvPZ14xIS5KyKRsqjbW9c64a+xYGN2E2iIa4
         ErIQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=S02HrczrGaEmZep1lvRp5XkNLZ1ACF2VptznQmdNFfRehistwmdrqC1xyUvNUITOLD
         eP3acLaWK+V4rlGwRLhBZbaLYAfk1KKD0EJuLdKMXAu07SD71jLHe2L5RJ+eI7Yt22IC
         wymEdexadqSDK/Bjn6Ca3IQcxcZD5YUgst40OcwcFMObApyzwyl0mmzTiuGvkxjxlxXd
         qc8gf1neXdCJ8PO071MKapmwvx0MQIKVqxyOiJ1PVhA6HkUTGvh8Wjp3FV7jwbG3YMlF
         yXw1kQJP0EakdOg8T0uBUotwBPrJ9ugRPVX0P0MOclpmCEU3xfxa7P0fFcQj5/0HB36S
         vOeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=Rkkmr9srS7iJfE4nU+UraWzG+iUQVWdnjsqSkqyGSRLzC44Jyz/4ygbt30Wt0+xeN1
         +H5BA9TDXQ3X9rC9423xB0w7vqGBF3hCqJtGPha7ZD/fWAs1KGsb2KFWhgI4q9QYo2Ib
         WwSlpbXLWVs4BIqMpKGUQ08SfZPzgQQhhJ8fGTJXH9ZtP0b+UdLhLW1D8i8k7OXJczAA
         v9erT8o7SHTrTHzgi97lMU2K4Xrq0zvDSdu3SVOyJLXb6PizR1qEG5IUPCkc8z0Hxhf1
         oHM93lSGAEReEA7FfzstUehzy35tYJRovSMWY4iEetuNp1IOJQKTvWXX9r70JQgo4Tho
         DOxA==
X-Forwarded-Encrypted: i=1; AL+hErF8zMUUL2FLzFdeVeitFWl841x3c5pF3GOJDjCL0vOd8y7prcD6ZAU1ejDM0PT0MMtHh6MB@lists.linux.dev
X-Gm-Message-State: AB4q+uG/jjPIoKBICUO5opXXgoqNnwI8oB1pGHzoynhQ40ZXhwi2KgzY
	9sCTywMQl/Cztq/6xscj68j2xrm1Pl74y7n8jDqn8LcFNOOPqmOh0X37epgVPSrrlV94Rz9B3H/
	X1utW9YYc9zTT0gU5kGo1tTqZg+HgQT0=
X-Gm-Gg: AZFdTZclOBaJaMilJ4cqJineMkH23opT4wHIoLwvt0iMu/XbkjkicNjztpWjPsEW25c
	Q9hW3kFhr3gYVUSP7Xu9O+VdYirHUz4w7ZpnK5tmFx77bKrwXBocpPsGsWVFy+RvoImta7MWpqi
	2LwTQYnV7hK3eHf/YzQhk179UFr/jdy/pZNh/FHmv3eJsVOGwpzScKKpU4TgOs4LTzkdP4uFbHV
	sjEjEwow4vSqlNR/sUGpF2vOFCQBldwn7pFwYE6K47s7MfFCoUkARhiqSYRtzH9D02LgVp/9x7+
	3sqPTyVfApirOZfppwbXEOgGjxaAwoBvzxwk1UwM6/64kKrNEUwzfuX4IZHqamJen48819xKo1b
	KB07ilK6jNOfEv4jY0b+tMQs5q9etTVaE3iZrZVLb5G/y9XdnRE+gnrLaVjJKyBojvBjJAA==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
