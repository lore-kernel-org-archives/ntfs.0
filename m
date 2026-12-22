Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945242;
	b=0NroEAC5hSL+13M32K/xk1cZVBaXWVozBZp857smVnJ8787dCMuB8j0ZiXhmJ2+fcsR0
	 +5gF0gt4Tr769cyF2H9NpMdUfir0SlAGPI0DQfEsvfIdwyt9Z8ElTMkYQXi5PJVLSLfPa
	 PSSodLwHTAcfG+bt5ZmuDvgMEWuhgCfGdcsC18DvaM1A/4exWvRSJODkmFi3tXHzc94Yj
	 8ALZKsq4C2jOUtP/VKhhZaD1fm7TbiIFFWkT9Rf/wj7uwASHZUygZWyfncQdS0LdNA50u
	 t8vUEwRmKUYEcpS4JSzaOsFmbFZOzHOjDRFpG3TavvpwETlWKEbrbb/ZRuz3zj1lrgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6MS5+/3FdC4xw2RWsOVPEvqM54J7vssrOaXsTkUtPd8=;
	b=xVGmccSlB4ReHx4fI03EadQsupQtcpjsvUgVakYKsway7rPiqC/z7ij83QJ5EqepM9oO
	 bhs6a/jaxuh0D5Ho9aFI0juxc5vGW8SEFBEGEPlk0te359SDms12TTrh7bxL2ePfJjtyQ
	 ITv9+9Zu4Ox7rNsZSAZeMZ945B6pxgDkCx8s4hvIlz2Z7H7ZuAHnuOXcl1zCSOlOqA24w
	 1hgsw/rkeINNa6gVBvdGfaXzDxHQCilTv406e5fa9InT76v+4mGvkgmvwpj3xbxLNF1n9
	 B49nOF4iPuUQEQYA6hoOn1aa9Ff0Q6LahC1sDZKArx/4VRSYYN2VTX6zvj3UuyM7XNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpxk1ud7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC62606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpxk1ud7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEFA71F000D9;
	Tue, 22 Dec 2026 13:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945241;
	bh=6MS5+/3FdC4xw2RWsOVPEvqM54J7vssrOaXsTkUtPd8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cpxk1ud71ODAU8cwJ4VYOqh6GtDE2FxSWYlRo9UXb1wlVW8sgtGBFLZZjnpFkZ8lx
	 wyFYJkqbaDDyZS5AKeLFiKa25I7KDaVb22Jt4RtfH+39eoyuwHSBJofHZTCOCn4TWG
	 G3zlxq7ug9PrXIzYtqIdUa+VJy/2Bj1f9xDD0B9m4eCmmh/NDhp9IbvmDbyjTSdrvN
	 ehBMhCLqw8og9+L8MYYZyakn+VhCIiD2Gv38SFlcLdVaqUOZZfjY5ZUeXx08MxWGI+
	 K0W9rTfJ+qhMSOLIJGBsTioDPFS+oR8g+R6p82Z/INXvITl69B0kWX11zsXKwlsyVm
	 wxRmR8+VkFyPg==
Message-ID: <sashiko-outbox-284372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/9] ntfs: do not hold mrec_lock while readdir copies
 names to user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-5-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
 <20261222-ntfs-metadata-folio-nofs-v6-5-47e4585bdaf1@proton.me>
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
Date: Tue, 22 Dec 2026 13:14:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: copying skipped entries in ntfs_readdir_fill()
  amplifies B-tree lookups
- [Low] ntfs: ntfs_readdir() grows staging buffer past limit and resets
  size to 8 KiB
--

commit 25868ada0ffb7e813c9ffadb79c54cb69aa355a9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not hold mrec_lock while readdir copies names to user space

This commit splits ntfs_readdir() so that index entries are copied into a
staging buffer under mrec_lock and emitted via dir_emit() after dropping
the lock, avoiding a page-fault deadlock with fsync().

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index c0853ae213645..f0305af956471 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -1011,55 +1004,12 @@ static int ntfs_readdir(struct file *file, struct=
 dir_context *actor)
>  		}
> =20
>  filldir:

[ ... ]

> +		memcpy(buf + *used, next, len);
> +		*used +=3D len;
> +		ie_pos +=3D len;
>  	}

[Severity: Medium]
Should ntfs_readdir_fill() filter out skipped entries before copying them
into buf?

Copying FILE_NAME_DOS, FILE_root, system, and hidden entries verbatim
wastes roughly half of the staging buffer on Windows-created directories
with 8.3 aliases, doubling B-tree lookup round-trips.

When remaining actor->count is small near the end of a getdents64()
buffer, ntfs_readdir() clamps limit to ~1 to 2 KiB.  Across a run of
skipped entries such as hidden files, ntfs_filldir() does not consume
actor->count, so the loop repeats ntfs_readdir_fill() every few entries.

Each extra iteration reacquires mrec_lock and runs a full root-to-leaf
ntfs_index_lookup() with ntfs_ia_open(), kvzalloc(), and ntfs_ib_read().
Skipping those entries before memcpy() while still advancing ie_pos would
avoid the wasted buffer space and repeated B-tree descents.

[ ... ]

> @@ -1090,6 +1036,113 @@ static int ntfs_readdir(struct file *file, struct=
 dir_context *actor)
>  	return err;
>  }
> =20
> +static int ntfs_readdir(struct file *file, struct dir_context *actor)
> +{
> +	struct ntfs_inode *ndir =3D NTFS_I(file_inode(file));
> +	struct ntfs_file_private *private =3D file->private_data;
> +	struct index_entry *ie, *last;
> +	struct file_name_attr *fn;
> +	int err, size =3D SZ_8K, limit, used, i;

[ ... ]

> +	while (1) {
> +		/* An entry is up to four times as large as its struct dirent. */
> +		limit =3D size;
> +		if (actor->count > 0)
> +			limit =3D min(4LL * actor->count + SZ_1K, size);
> +		err =3D ntfs_readdir_fill(file, actor, buf, limit, &used, first);

[ ... ]

> +		if (size < SZ_32K) {
> +			new_buf =3D kmalloc(2 * size, GFP_KERNEL | __GFP_NORETRY |
> +					  __GFP_NOWARN);
> +			if (new_buf) {
> +				kfree(buf);
> +				buf =3D new_buf;
> +				size *=3D 2;
> +			}
> +		}
> +	}

[Severity: Low]
Can this grow buf beyond what the next iteration's limit allows?

On a 4 KiB getdents64() call, if the first 8 KiB chunk leaves
4 * actor->count + SZ_1K <=3D SZ_8K, this allocates an order-2 16 KiB buffer
whose extra space ntfs_readdir_fill() can never use.  Guarding the growth
with actor->count =3D=3D 0 || 4LL * actor->count + SZ_1K > size avoids this.

Also, resetting size to SZ_8K on every ntfs_readdir() entry repeats the
8 KiB -> 16 KiB -> 32 KiB ramp-up and extra B-tree lookup passes on each
continuation getdents64() call when the user buffer is large.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v6-0-47e4585bdaf1@proton.me?part=3D5
