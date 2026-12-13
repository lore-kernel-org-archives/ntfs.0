Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797131337;
	b=LF4UWUfGkLA49TYlanAyqTZ2etv8dn8JNWsD0aYBYEKiBjN0+hwekkDC+bEE0m62U0ha
	 D9HSYPF7KZZldzv1099CMXrjyOqy3UewvC6h0h27yhdhGqYe6XLUL/e+mXgnyFAbpwRoa
	 IN8bJ2mrcvmtwu2/3dizI+o2vLGOBMll00vKJcsRC62C5p7cwFu1YUuKiGCUpd7PewOWv
	 KFu+q5xbjJDTKFjkJgxwGKgro105ClyZiVVeAcghBaX6+CId9PhCmlABNGjmrhIrKpP3+
	 +Z8KZ341Dsx2QULLCxH/PH82mI2JR90/E4yMUZx/wswhFAou65um/bBeTnkGVK/d5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vXgIp0Mt61oT4VfYDXrpxuCXtHHeOXTAhy2QYQY49wU=;
	b=JaJY9gEQw317WvSd1/Y8ntzFUvsKMVuNWh1G/n2OyKOqPVXyz5AxA20OzWcQzQQ+H7mW
	 LivIe+w3FuQFjCoksWBgc9U765rNbS6jQqUQwuTRPIMEKnolFS4xCfkEdqeJPqIY+jAgx
	 B69rpUTnl/F0qUfpYXo1Y14wQHmw1+MZnMHcGpXb9XBbKb038UwTzVjyeAQ64dTE8WEQH
	 XD5wo5qROy8Qv7r+KtP0rGfhPcW8NrDA+BtMs0OCv0fWTk2Ln5ABC4UnoCGO/ZsQ1VPAz
	 Jo1dQMHBfMb9RAQa+KAytnxAc9XMpsQLzrhemKSzNs9gBM+wygscEY2HMEX4QMKf4RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0hS+68d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FE9606A31D
	for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 03:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0hS+68d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D911F00936;
	Sun, 13 Dec 2026 03:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131337;
	bh=vXgIp0Mt61oT4VfYDXrpxuCXtHHeOXTAhy2QYQY49wU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l0hS+68dK9Ah0ouFA99zQ/zhl8vk0PpGUrO7inlM5bD6Pn8GSFhYkVyozTg+6sZxM
	 OvlWjS87xJ/nYeqjVfjp509iTxAU1yd4jnMgpQNWANu7HRcUgBiQplCTBvbcxgtYzH
	 qQOcmbE+iqfGqxjtUMpEMDHWARTZRL9Wg7NTm5v8z5rJ/41T1/XnRyvcTvI932xbvn
	 GNl1MXf3hzJsP2u1jKQaKy+jE/i57Qq6iRcabDShwdRFHsKhqkfteFoeq/jvUCc1uT
	 NM7b1CBKNUGtq+2WWmPqdjB9XNdlNuN2lEQZIMUK/CHIGyyWeW49zdsAGGK3M/yGnB
	 5BmBxiO85ZdYg==
Message-ID: <sashiko-outbox-266247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: accept inodes whose link count is above their
 number of names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261213025856.1980788-1-rich.varone271@gmail.com>
References: <20261213025856.1980788-1-rich.varone271@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 03:08:56 +0000

> Commit 43d83fe1c083 ("ntfs: prevent modification of $Extend system
> metadata") calls ntfs_is_extended_system_file() for every user inode.
> Before, it only ran for a file without an unnamed $DATA attribute. The
> function returns -EIO when the link count in the MFT record differs from
> the number of $FILE_NAME attributes.
>=20
> Windows volumes can hold files that fail this check. On one Windows 11
> system volume, 179 of 5,000 sampled files can no longer be opened. With
> errors=3Dremount-ro the first one also turns the volume read-only:
>=20
>   ntfs_is_extended_system_file(): Inode hard link count doesn't match num=
ber of name attributes. You should run chkdsk.
>   ntfs_read_locked_inode(): Failed with error code -5.  Marking corrupt i=
node 0x25 as bad.  Run chkdsk.
>=20
> In the six failing records that were decoded, the count is too high: 3,
> 3, 4, 4, 7 and 9, with 2, 2, 2, 3, 4 and 4 names. The cause is not known,
> [ ... ]
> An AI assistant (Claude, in Claude Code) found the cause, wrote the
> patch, the tests and this text, and ran the tests.
>=20
> Fixes: 43d83fe1c083 ("ntfs: prevent modification of $Extend system metada=
ta")
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213025856.1980=
788-1-rich.varone271@gmail.com?part=3D1
