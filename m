Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577971;
	b=AENN7sYYe5ainU1icXbA0v/C+870SdrsQLegJkocj0QE5pdRXT6SzCYqCY0dDB8u1RPG
	 S7JYRiQqXjR+suxc7brIhiimwyh1BXzMUi56S3X/0WZa5Ti4Fp3I9ZoFbTbL4mSK1ngkJ
	 pQTCut4HZy7PLWdL5SEn/iD3nIf53st6tSmFM1mVH7QyMKCFLpX0o/h6AG9gMsEeWCEOL
	 +DW0GetqhI158pXeLS8F9C0qMQIWQb7KQV9Zka4qd0cwFhA3/vhgZSHtjwnGhA8p+E6er
	 5xFO74PnTQ3kwoJmXJVITFGYemdfgz9pRgO1O7q2eLZHo9NNWHaLgKUAd9LgOCm5E7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GC+iG+PF0jqbge9rG1NXPWyjmM5mENNmIKRK7NPmn6E=;
	b=yjlmNhqUwqtmYFlES7jYvKk8OrOniW9+89Xl6WOK/7/XeO3MxyXD3edFTg6/MyJmqQ28
	 QrjWvym45RLHg1uVZkKKdckrBtYBJ0LecvrcJElxCDzpUvZ2iOyLYpsiHiMuymVR/UXXA
	 +8O/zlWQVIs7nUJvNIXGQUErVqSnWGVAeKXqahKAVLSDz4/oUYR7aRQa0X2PGa7Cwv8l9
	 NNn7hWgJrQP8qtrgOKDRhTHZ8opyBmhK9ePhfCFBwlGRpWtycDgbFABfNL/cUa8namy/Z
	 VROAi7DU4ZB89KWbKa5jGWtaySUJJhhyR/+ifT1+IPHrcrchlecTbpz6iVPr87L7ynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOsLTNI7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C055A606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 07:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YOsLTNI7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 895601F000DD;
	Fri, 18 Dec 2026 07:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577971;
	bh=GC+iG+PF0jqbge9rG1NXPWyjmM5mENNmIKRK7NPmn6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YOsLTNI7XmWaRxOexAbpK8I/QgPqXQw2sys24bCs8P6Ow26Jnc3OkXtNZw5Hqkz/l
	 9JM324chkAF7I9MpFM4sDLNXYtf1fF7OYeiPiKNyEIDPw4JnmNht/hveJq81CJ7mmx
	 d8GcGwm7rKe9g+HKiziCgsO1nLr4ypOX7vFbYUZ0tz1jnZ3rnW6v2J1tDiG65nOB5A
	 fVpxVjyi4a5YY1forUcM25ccwM2b0A00Taons8jfI9LxAg32ICbfB4lKWCkM17L22p
	 Wc2TVOxYfsOGOj4ZxdpS9P+WW/TpoDnchI0in7qJAJBdbFDgyXflhqubSziXqGAM0Q
	 CAUj5m+xU9ePQ==
Message-ID: <sashiko-outbox-276885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/6] ntfs: roll back the size update when the
 attribute lookup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218065655.2253323-2-zenghongling@kylinos.cn>
References: <20261218065655.2253323-1-zenghongling@kylinos.cn>
 <20261218065655.2253323-2-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 07:12:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: contradictory folio-lock comment in
  ntfs_inode_rollback_enlarge()
--

commit af4a619ce2162621394a73c2677635eb504a6bbe
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: roll back the size update when the attribute lookup fails

This commit rolls back the attribute size update in ntfs_enlarge_attribute()
when the post-truncation attribute lookup fails, handling resident
attributes inline and deferring non-resident rollback to
ntfs_inode_attr_pwrite() after releasing mrec_lock.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..06c1c702b54ce 100644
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
> +		 * Writeback and the resident readers lock a folio before
> +		 * mrec_lock, so the folios cannot be dropped here.  Wait for
> +		 * the writeback past keep instead, and leave the attribute
> +		 * extended if that fails.
> +		 */
> +		if (filemap_write_and_wait_range(vi->i_mapping, keep, LLONG_MAX))
> +			return;
> +	}

[Severity: Low]
Is this comment (and the matching paragraph in the commit message) accurate
about folio locking on internal attributes?

The comment says folios cannot be dropped here because writeback and
resident readers lock a folio before mrec_lock, yet the next line calls
filemap_write_and_wait_range(), which acquires folio locks via
writeback_get_folio() under the same caller-held base_ni->mrec_lock.

There is no lock inversion with base_ni->mrec_lock for non-resident internal
attributes: ntfs_write_iomap_begin_non_resident() locks ni->mrec_lock
(already unlocked before rollback), and resident readers do not run on
non-resident attributes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065655.2253=
323-1-zenghongling@kylinos.cn?part=3D1
