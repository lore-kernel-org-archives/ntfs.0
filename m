Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986809;
	b=kt5pLHe2tn7ffgkAGJC6aeqCXK1PKyrlKse/z6+8EA32cCPKaAmWs22/f3LMEVWn2/1Z
	 DuzFZF9VsSPo1F9D4gqLoXUaQlSOtqm8QTHDg7xeQNnWgeRIVrPz9MSsLKSBtR1QLwIei
	 /TeGwe2lZdL9Nvj1Zsl/NtkIDv7nDhchme8xerhFcU2SusefMMffcVtJHNyJEMk0fIp6c
	 7fXwoFJrVJauWc9wga8ytGuaTPynEU9xhFLeBWKp4yjskvESFFsL1P6+tMY+fsldPAsUm
	 Wl7VxwuZRY7FRdURREFqewgZQ7sKcp83TbO1HN6i4QfpgBEZwOLfeKLkfi2sQ88qR1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f+u3BWzVouoJ2Zm1TXJrhyyfMJqhgGiSC3ZjofSFSXk=;
	b=HaJX9xd6r/fYjMaMnlrfFPjOcavjgEV1XP/C4GiGrC4b+Scp1cxnj+iASn+b30mq1+Xh
	 /9mjaXN8ANKsKiH08CvP3nYtGvVUUzhiysAp3ZLtFbki196R77ex+PWHCo/K47VaX5Lup
	 9Sxrvo70USYG4crn7AfxP4CU5kr+4u78MYKYvwUFf7aXA80kp2YsUPjv+70q4NwlQBvCB
	 Ef+GvXU1ciBxNTQCZEQXAjRHgSu6Z1GgPHvGWBbnTJ5c63DD45pjjIPh/J5khlytn5dh+
	 rGWImkF6Pjolw4RKA7fOOCMWmk/vtOi3Z3P7LThw+jRvWiCHbxe9OsBaZ/ieUCSi0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnNU7GDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BFE606A327
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnNU7GDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD281F0093B;
	Fri, 11 Dec 2026 11:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986808;
	bh=f+u3BWzVouoJ2Zm1TXJrhyyfMJqhgGiSC3ZjofSFSXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KnNU7GDGjPIHuYgzelqy2EE/1eooUir7/U7IHCGcbeqChYOVVDIYp9KnYmDAdTTOm
	 ZqkpZW+UHKcfzUgZigy+3J/DtzDa/i+Spnrhzx0fDM6QayYDl4p1o1plAxKqkZ2G11
	 QWuFuC2ikgdlg9BAhdE2lQsYh2cZHpMoFfpzOnOHlcK5RwoZPylTZ+pn5WIKy/0klN
	 KY543tG0JTzkl/lrf21d+H2sY80DH0D+K31ZANscmsJN5YcLN/+i6VZIYBESz6Efz9
	 TcslQaYeVubjJOFgoA4w4fH/iGmHSQGr797rIF5fH8iqr14z9pQbkySTauAZ+VGaLr
	 xtGQpgRa0EmzA==
Message-ID: <sashiko-outbox-263195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/18] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-8-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-8-41e2bcd7b099@proton.me>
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
Date: Fri, 11 Dec 2026 11:00:08 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: unconditional full-file runlist mapping in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: quadratic runlist scan and realloc in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: unconditional IOMAP_F_NEW defeats
  ntfs_buffered_write_iomap_end() guard
--

commit ba3980a7f2bd66f03fbe136c8b5ccb3de29493a0
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit adds ntfs_attr_punch_delalloc() and hooks it into buffered
write ->iomap_end(), the ->iomap_begin() zeroing error path, and
ntfs_write_rollback() so delalloc clusters left without dirty folios
after a short or failed write are turned back into holes and their
reservations released.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 568119733b4a8..6078e9d59d1c4 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4469,6 +4469,69 @@ void ntfs_release_delalloc_evicted(struct ntfs_ino=
de *ni)

[ ... ]

> +void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 =
len)
> +{
> +	struct runlist_element *rl, *punch_rl;
> +	s64 vcn =3D start_vcn, end_vcn =3D start_vcn + len, run_end;
> +	size_t new_rl_count;
> +	int rl_count, err;
> +
> +	lockdep_assert_held_write(&ni->runlist.lock);
> +
> +	err =3D ntfs_attr_map_whole_runlist(ni);
> +	if (err) {
> +		ntfs_error(ni->vol->sb,
> +			   "Failed to map the runlist to drop delalloc runs: %d", err);
> +		return;
> +	}

[Severity: Medium]
Does this need to map the entire file's runlist just to punch in-memory
delalloc runs?

LCN_DELALLOC entries only exist in already-mapped runlist fragments, so
ntfs_attr_map_whole_runlist() is only called here to satisfy
ntfs_rl_punch_hole()'s LCN_ENOENT terminator check.  On a multi-extent
file opened from disk, a failed buffered write or write rollback (even
when ni->i_dealloc_clusters is zero) will synchronously read every
unmapped extent record while holding i_rwsem, invalidate_lock,
mrec_lock, runlist.lock, and a folio lock when called from
iomap_write_delalloc_scan().

If mapping an unrelated extent fails, returning early also leaves the
already-mapped delalloc runs in place and leaks their dirty_clusters
reservation until inode eviction.  Checking !ni->i_dealloc_clusters up
front and punching in-memory delalloc entries directly would avoid the
full runlist load.

> +
> +	while (vcn < end_vcn) {
> +		rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +		if (!rl || !rl->length)
> +			break;
> +		run_end =3D min(rl->vcn + rl->length, end_vcn);
> +		if (rl->lcn !=3D LCN_DELALLOC) {
> +			vcn =3D run_end;
> +			continue;
> +		}
> +
> +		for (rl =3D ni->runlist.rl, rl_count =3D 0; rl->length; rl++)
> +			rl_count++;
> +		rl =3D ntfs_rl_punch_hole(ni->runlist.rl, rl_count + 1, vcn,
> +					run_end - vcn, &punch_rl, &new_rl_count);
> +		if (IS_ERR(rl)) {
> +			ntfs_error(ni->vol->sb,
> +				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
> +				   vcn, PTR_ERR(rl));
> +			break;
> +		}
> +		kvfree(punch_rl);
> +		ni->runlist.rl =3D rl;
> +		ni->runlist.count =3D new_rl_count;

[Severity: Medium]
Can this loop go quadratic on a fragmented file?

Each iteration restarts ntfs_rl_find_vcn_nolock() from the start of the
runlist, so skipping non-delalloc runs (such as during rollback over
fragmented FALLOC_FL_KEEP_SIZE extents) is O(M * R) even when no
delalloc runs are present.  For each delalloc run it does find, it
linearly recounts rl_count despite ni->runlist.count, and
ntfs_rl_punch_hole() allocates a discarded punch_rl plus a full copy of
the runlist.

When iomap_write_delalloc_release() invokes ntfs_write_delalloc_punch()
once per clean gap between dirty folios, those full rescans and runlist
reallocations repeat under i_rwsem, invalidate_lock, folio_lock(),
mrec_lock, and runlist.lock.  Advancing rl in place (or starting from
__ntfs_attr_find_vcn_nolock()) and converting LCN_DELALLOC entries
without copying the whole runlist each time would avoid this.

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 616a40a7925ab..45c9881c1edb0 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -805,18 +815,75 @@ static int ntfs_write_iomap_begin(struct inode *ino=
de, loff_t offset,

[ ... ]

> +static int ntfs_buffered_write_iomap_end(struct inode *inode, loff_t pos,
> +					 loff_t length, ssize_t written,
> +					 unsigned int flags, struct iomap *iomap)
> +{
> +	if (iomap->type =3D=3D IOMAP_DELALLOC && iomap->flags & IOMAP_F_NEW &&
> +	    !(flags & IOMAP_FAULT) && written < length)
> +		ntfs_write_delalloc_release(inode, pos, length, written, flags,
> +					    iomap);
> +	return written;
>  }

[Severity: Medium]
Does the IOMAP_F_NEW check here ever filter out pre-existing delalloc
extents?

ntfs_write_simple_iomap_begin_non_resident() sets IOMAP_F_NEW before
checking lcn <=3D LCN_HOLE, so pre-existing LCN_DELALLOC runs get the flag
too:

fs/ntfs/iomap.c:ntfs_write_simple_iomap_begin_non_resident() {
    ...
		iomap->flags =3D IOMAP_F_NEW;
		if (lcn <=3D LCN_HOLE) {
    ...
}

Because ntfs_file_open() advertises FMODE_NOWAIT, a pwritev2() with
RWF_NOWAIT overwriting an existing delalloc extent that returns -EAGAIN
on a locked folio still enters ntfs_write_delalloc_release(), blocking on
filemap_invalidate_lock() and filemap_lock_folio() across the range only
to punch nothing.  Moving iomap->flags =3D IOMAP_F_NEW inside
if (lcn <=3D LCN_HOLE) would make the guard effective.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D8
