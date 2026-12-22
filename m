Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958735;
	b=K858v876vt9YV4CJAYDhvUDVY6NfmbtI3FScqgDerNy29MLClAlhvm/Bayag89tvj6d/
	 fKBA1qCYiKITIHCsYVn7H3UOmwf0fFBwNfEu24dF2Z0Qo1JRstAC38j5aGBF2boV2yiyN
	 x2bR0+rAssVlXrXJxyC5geHjokMA/8MzfDyOCMQnqUZslZ0q1NKbbuedzGWBhDKpvM53w
	 sANr5vGjOHX0TeFZgkoFDh50tl3BzPoZRnHPeFmK1aBYOOkK+ovovKL8jO2Z+iSf5M95Z
	 TBbY6on2VBqJDXpRQpAPaFDchSDMIiDXdWC1xUy+mxlHi8YXNITDE9inDXLhI61H+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/wdBoiMtNKUsULA0FBZbq9R99ga7nVcSd6iISwibYRs=;
	b=uNxWp0fTZQtRAePAFson6uCJt5R/MWg1nFLR2FyzY+ejylpFjMeUP2RKKdtretLkyu+d
	 AncBwlICKJC0M7D8PEZkgJMemo1nk8uN8l1f9+sS0Novyn4tOey4thvWxlY4j/T1dHjN5
	 FDFGInB1wjRMKFF/QJWVH6qL65FJCY0tOxl0jO3el1rt/NemX7A+K9Vev+6s2HL8tllvn
	 EMD/nBzZZ/mNoES/W4bS6i2MGtLK5i+sYcHTDCzHGU073xSOw6PgVKHe4PeQF+jTAgGYX
	 HP8957uO1T09tEpUlH1XkYHfgJG3mRNy3TqKAMFR37CAAtlm8g4UY09Ibu69ivll/Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKqG2gZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60360606A336
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKqG2gZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D502C1F000DD;
	Tue, 22 Dec 2026 16:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958734;
	bh=/wdBoiMtNKUsULA0FBZbq9R99ga7nVcSd6iISwibYRs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gKqG2gZoHslNmV1cWsHf52lnrIJmYCWuymxc3smWCpPWmGOOrBOCCQFs6KtW1IYAP
	 uiBO7+veWS95mvWZj56Hp2uUah9Wg/U8vbmgE8kQCbig1sYdooCqfiwaAZ3p+dpIpM
	 vzY+KycsF7xLAbLHS7I+aXprnLpBCMVTdHLiAflEXFz4du1oLCLJzaOl2w/rX+QQ5A
	 zCDzbDo0/hu75lWaSWlozFvcCx4H09E9+Kt7meHFunrHFyi6uSmiEo9ITY1+xmKOEY
	 7W0rAGQ1KWkPk9bQmHBo7O05AaTl3zbgOXf1VDMbaHYXpGh17qfOhJ3tOg7YVOW6rL
	 1lQbRh5Zey6fw==
Message-ID: <sashiko-outbox-284656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/9] ntfs: do not hold mrec_lock while readdir copies
 names to user space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-5-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
 <20261222-ntfs-metadata-folio-nofs-v7-5-7b0302ea8641@proton.me>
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
Date: Tue, 22 Dec 2026 16:58:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unscaled actor->count check in ntfs_readdir() defeats
  32 KiB sizing
--

commit d3419bc7c1f9c8fc3c11a34e1bf5f934c9369c2b
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not hold mrec_lock while readdir copies names to user space

This commit copies directory index entries into a temporary buffer under
mrec_lock in ntfs_readdir_fill() and emits them from ntfs_readdir() after
dropping the lock, avoiding a deadlock when dir_emit() faults on a user
buffer backed by a file in the same directory.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index c0853ae213645..de734a3d003c0 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -1090,6 +1054,124 @@ static int ntfs_readdir(struct file *file, struct=
 dir_context *actor)
>  	return err;
>  }
> =20
> +static int ntfs_readdir(struct file *file, struct dir_context *actor)
> +{

[ ... ]

> +	/* This is a large directory if an earlier call did not read all of it.=
 */
> +	if (private && private->key_length && actor->count > SZ_8K)
> +		size =3D SZ_32K;

[Severity: Medium]
Should this check scale actor->count by 5 and allow actor->count <=3D 0,
matching the growth condition in the loop below?

An ntfs_readdir_entry is up to five times as large as a user dirent, so a
4 KiB or 8 KiB getdents64() buffer fails actor->count > SZ_8K and starts
at SZ_8K on every call.  Callers that pass actor->count =3D=3D 0, such as
nfsd_readdir_open(), also fail this check.

On each subsequent call over a large directory, the loop then frees the
8 KiB buffer, reallocates 16 KiB (or 32 KiB), and repeats
ntfs_readdir_fill() with another mrec_lock acquisition and B+tree lookup.
Using (actor->count <=3D 0 || 5LL * actor->count + SZ_1K > SZ_8K) here
would avoid the extra allocations and lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v7-0-7b0302ea8641@proton.me?part=3D5
