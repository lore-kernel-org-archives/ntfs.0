Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807749;
	b=ApnNTzKmQQw42XsYJ17OSm7LKCDByElMj7hH6i+Kg5n9PzECtUK3fOqf8iyqaUH9gNkj
	 eEWZIhSrYlOwc0hgViwB4fdY8nCqHFrGdMZSU6iWTXUN08A+XLPjL5icFuXm8RA23KKn4
	 ob2UdfEigzGUbV55kP1X7CbKv8b9kaWvjS+zVbwS19cA60s0oyLa9GpdNXEztv0NINYGm
	 OZGc8L9KdIj8TUOmq/RamJ3Cfzh1msJiVT0xvC6sDxuv0hQpzbN9sl/HTpfaWqgNT0M8E
	 TuAl4NG1xreP9ixJApiYmmEL2DeMZsnJWdhSrgbeSSAO3J1JiRf4V9biUKebxd8eI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JwztIEIuTUq5HUZ1rG7Gr2LMjA3OPOq6FdFaxAPbepA=;
	b=QncHChgA9tI0LTLpSjEnPbT9VKcLjkWSD+APgIfwwagfAaRkDahHXNPlNXFQdoX6sG9B
	 5I1zp7F1h+pRzGWR3w6kiOyuDi4Wnnr3gNHJPjcVt34zmmv7AdBC+vli9KXZZlNOHzowq
	 ESPR33xDGAH9e4eFIjQ52/tgn2QOVZZaDhwagAGIVxdF76rb6StvHtneeaJBPByEchlYL
	 /7FmPZPQBts3wRiFzmJ45fwJ4XYX/gVW1Bnkm/RN8F/l6La6OgbPYf7asaiqJdCIAgxG4
	 5Akh1Gg35xTsX/xljqXu82/ykzXUrNzN4e6FyswvacWtCve8luD1/TDLvJvE0ALcl5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llb5+qRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD25D606A683
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 12:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llb5+qRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B53F1F000C4;
	Fri,  1 Jan 2027 12:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798807749;
	bh=JwztIEIuTUq5HUZ1rG7Gr2LMjA3OPOq6FdFaxAPbepA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=llb5+qRz1sn1hSk7VezNsm8DGRxYfViaTs2iBwBVp2lyv9Ppati3Yyd/HLzBn9O5r
	 IwIsbGhoETzea9k+8si0MHrvFxyVNA5+qRA2ygl3zG4lrp20wdAXRYsG8BrU8IR6Mr
	 M5zI/DT8AH9CfTmh+dnrOokoFRYvtSyVOH3sTjeaLB1rOw5ywWh4sUVKO+ZlWOeXQq
	 tia3AjvhDa1qPrkqUw2k9rfJo7VZo1DVKSKTn4jJ/CUdVrfOQfM7Md5gJ0gBOV3p+s
	 grKUkr1RYqQCo6PR/aktlL9HVDQkvodWxSUZR+hxVi1sr5O7H6jj8Gn8cEZsQKiU72
	 hQBfZdLAqNgqA==
Message-ID: <sashiko-outbox-294715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: fix recursive locking and self-deadlock in named
 stream paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yihuai Zhang" <ptilopsis@cuc.edu.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101123927.901984-1-ptilopsis@cuc.edu.cn>
References: <20270101123927.901984-1-ptilopsis@cuc.edu.cn>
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
Date: Fri, 01 Jan 2027 12:49:08 +0000

> NTFS allows named $DATA streams on both regular files and directories.
> When creating or unlinking a pathname named stream (mounted with
> streams_interface=3Dwindows), the VFS caller holds the parent directory's
> i_rwsem with subclass I_MUTEX_PARENT (&type->i_mutex_dir_key/1).
>=20
> ntfs_create_named_stream() (and ntfs_remove_named_stream()) calls
> ntfs_stream_update_base_time(), which acquires base_vi->i_rwsem using
> inode_lock_nested(base_vi, I_MUTEX_PARENT). When base_vi is a
> subdirectory, it shares &type->i_mutex_dir_key and triggers a lockdep
> recursive locking warning on subclass I_MUTEX_PARENT:
>=20
>   WARNING: possible recursive locking detected
>   syz.1.240/1213 is trying to acquire lock:
>   (&type->i_mutex_dir_key#9/1){+.+.}-{4:4}, at: ntfs_create_named_stream+=
0x986/0xcc0
>   but task is already holding lock:
> [ ... ]
>=20
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101123927.9019=
84-1-ptilopsis@cuc.edu.cn?part=3D1
