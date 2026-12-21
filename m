Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816934;
	b=irUxSH5swuUoMkGlCPdpE7EdrezrveE06YXyFZOyAqzJlueTAhBcvDdJQbygWdF0iQOY
	 R9QlCyZh9nhrNzsVCEhwVpITGnwpLJ/fVf3efKF3T8vCs3Qo7n7CHJno9H3qVwSgm8rpn
	 FTaGJy/hQmhQByvGJVEprG3PKD6YCXWOwMpl+XqYEPkmgczNqcBTME2rmLQHPUg3COE2T
	 q6gsL9CsftxsFYpcimoVmL6ib3lZdCWp5LHihzc6NnOxUUI2PSZz0+qrw2RNA71QmPx6F
	 pBEEBZNnywASJj6tTSw2toQX6xvXL01q4zPyYZbKEHAfux9CDSLpoa4HmUpWHIQaTvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iWXwGXvp/ieq69dk6vOSznygA9tn0McFNfR7Y8l0d6k=;
	b=lwI4v5CZkHu/2WJAyUufgVpFhd9mQZ5rXNdrwYRYvlDcWk3RJeHzd7iV+asvUomUMfK7
	 9JbNuoqWw2MPWaTNj/SISFWbVq5gIEf42D6rbTZ4ztD245knR9EXMOvSZLP93oqNfjKS1
	 VHL6BzQ1tyGLTl63h83mbC00ZmEiiVnAjFTCbbIbsz3a5iDX0RyW+u19ZCl/mMJADREV7
	 x1sEGMY7Uuoy5uJcuafhUnsgV3UlVPO9+CUTCFc+b4swkWixtY0GYmcCKoy4zeVujmvh6
	 27F+L5w8mOiohVMPTORS9/ApD7CB4FponLVsW7XPPiKRD/o2J0L53f/ygs9DlfHO0JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCkhHwA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0407606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 01:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCkhHwA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1EBB1F000D9;
	Mon, 21 Dec 2026 01:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816933;
	bh=iWXwGXvp/ieq69dk6vOSznygA9tn0McFNfR7Y8l0d6k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VCkhHwA9c6YiWyr52RHwiKaWsZa2iPJ5kktrgT727vW2GPNjfzD9HSQaOLL+E5vyC
	 SuhgtGKshqQcPkds4aTBHd1MHSX+5Dps83FnziYmHCleUADAHF/jZ3t21+l3C5FXQx
	 dJiCT1Qmcv5Uz7CMN16/EEWGhSN/L9At/Q7TUDjrslLvjVIn5bdn/eOt7+pV+elXb0
	 1cJbb01wWWoM2+MiAHwGIJPr28zhUechBzyW/Rf2l6k4+Pf0Km4yfYzgfJtDenNCIQ
	 ReAG6vkZvQ8o2fuyToLdbEC+bia2s8eb7l9tI0H149VJvRkYP9atxbfqOgT4f93pWT
	 W2ZSIz9lxiDCA==
Message-ID: <sashiko-outbox-280827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: check the new name of a hard link against
 windows_names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
References: <20261221012820.74133-1-evanfengff@gmail.com>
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
Date: Mon, 21 Dec 2026 01:35:33 +0000

> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
>=20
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
>=20
> Check the new name in ntfs_link() as well.
>=20
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221012820.7413=
3-1-evanfengff@gmail.com?part=3D1
