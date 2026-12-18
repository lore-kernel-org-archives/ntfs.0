Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582337;
	b=5jPQ3/vk45WZE/95rjXBa6KAIH4A4hs05oIGOcV9+DFplhzi4C4UttcJ+BkwtNPJp/Iw
	 8yTYS655ucXmxj2GySJeUjYdmJvP1vvWwzTLPQSbZOTWkiJIn3wLTzOBlO+CUMUCs5wV3
	 clTwUrxLU+pLzCWHWcrKoWKxksbvWZozkDxC1PphFVF6xgzdRb6U3f9yt/jXpKAScXNLf
	 lgL+QWLm9tz/pgvtvOt/H157qFXLZiFT52AQxZW1chhgeRRMrMeiXmMl5lvPjPPvTkwdc
	 5Hj+2IyKHIK9mLowYhwTsKZ7CD7poQyZilGP/FHAsVCdHfHlcM0xytrZ8HVhnav3BKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=axv2iq72Z9pdZzc+ZkPPpqDjoybEqJ+OILqJuAsBl0M=;
	b=G0jBGnQ36F4V7d54TqhnvorWwfEXGwXT59OeuAyZT0SlNbeL8Il1CBtM9AsEJoowzp2b
	 v/KrnPf2RmHb8MgJZVBDxYOGClMubWd7by12DGYHUz2NJ92dis1HkIIRuMfW5EHEpnrXj
	 fo8A8eO3VDrPue+mn4QEVaj4Jvh1sNdosZpwjUlzxNgw6wzNwTOXP9hQK+fw7OPiL1d+k
	 Z9n8YS792TyIb5qTmsWD8TF/ovTjt4ov/ED33mb6mcS3dg3lT1ZZPa94QjGjUGg0Shm/A
	 e4V1vfiFytItoyV5yyQGPTAYhfFG32g0Vo+VvanDxLMo9RZRredI5NH+AirGos93cZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+Vlnk2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D058606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+Vlnk2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A52CB1F000D9;
	Fri, 18 Dec 2026 08:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582336;
	bh=axv2iq72Z9pdZzc+ZkPPpqDjoybEqJ+OILqJuAsBl0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f+Vlnk2eUxcyJimpKkmtrDT3zOg2uShT3cmVJOZlM6sL1byO1HaTdK/adMJQ1bU1v
	 3aDlPMNeM/cetz3d25Sw5b8Whs0lmpGxEdUakGsaKmFcfg/Hvpkthg1K5zzlLbmqKK
	 AbPsl19RkyMX8JVXaQL6MuQXAwzRBOp4YlZx6j8E9XCO10ZLMOLu9TKRqoM1pk7ozL
	 OhMK8kvR4cq6PO6pfnx82GbzpLIQNFmFr5bVpxkwVzHEIyDl+1B0Kp1kRCAmjfA2KO
	 ICSxjqcIoKQkr2AI66mAqNv0vFvdhp4YtSZoc1sZk6URRsedY4vSmi6QaikvLvAtAi
	 OEw5wKV0+x4lw==
Message-ID: <sashiko-outbox-276990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218080422.2282795-2-zenghongling@kylinos.cn>
References: <20261218080422.2282795-1-zenghongling@kylinos.cn>
 <20261218080422.2282795-2-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 08:25:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: misleading lock rationale in ntfs_inode_rollback_enlarge()
--

commit 584c4fc0264de0027ca0e15951487b06593a5139
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute size extension in
ntfs_enlarge_attribute() when the follow-up attribute lookup fails,
shrinking resident attributes directly and deferring non-resident
rollbacks outside mrec_lock in ntfs_inode_attr_pwrite().

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..3a8f94c3b880e 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -4109,6 +4147,69 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(s=
truct inode *vi,
>  	return ret ? ret : written;
>  }
> =20
> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_init_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(vi);
> +	bool stream =3D ntfs_inode_is_named_stream(ni);
> +	s64 keep =3D max(old_data_size, old_alloc_size);
> +	unsigned long flags;
> +	s64 current_data_size, current_init_size;
> +	int rollback_err =3D 0;
> +
> +	if (stream) {
> +		truncate_setsize(vi, old_data_size);
> +	} else if (NInoNonResident(ni)) {
> +		/*
> +		 * Writeback locks a folio before ni->mrec_lock, so the
> +		 * folios cannot be dropped under the record lock.  Wait for
> +		 * the writeback past keep instead, and leave the attribute
> +		 * extended if that fails.
> +		 */
> +		if (filemap_write_and_wait_range(vi->i_mapping, keep, LLONG_MAX))
> +			return;
> +	}

[Severity: Low]
Is the lock-ordering explanation in this comment and the commit message
accurate?

At this point ni->mrec_lock is not held: ntfs_inode_attr_pwrite()
unlocked mrec_ni->mrec_lock before calling ntfs_inode_rollback_enlarge(),
and only the caller's base_ni->mrec_lock remains held.

In addition, filemap_write_and_wait_range() locks dirty folios on
vi->i_mapping via ntfs_writepages() -> iomap_writepages() ->
writeback_get_folio() under this same lock state.  If folio locks
inverted against base_ni->mrec_lock, this drain would hit that too.

There is no inversion because ntfs_write_iomap_begin_non_resident() takes
ni->mrec_lock (not base_ni->mrec_lock) for non-stream attributes, and
resident readers like ntfs_inode_attr_pread() do not lock folios.  Could
the comment and commit message be updated to describe the actual locking?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218080422.2282=
795-1-zenghongling@kylinos.cn?part=3D1
