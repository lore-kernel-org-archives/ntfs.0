Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959341;
	b=qq1d43oHpPSgHpgy92VP01wluo4r86skd+XYXTqLA7mAcfmZXz91RsCl2Y4/0h7gPfTA
	 zfiFh6+2EYDaQksSQlrY55lINWNtOAyBgrM5HSAPr1LZa4vnD9KUUyjVX4J3kbNa3pUAR
	 djm+u1sfpAgSxWfRcYwUlEB/msPQ1RAqZAhClATYIpDqqUQxVAmhBvgOl9stXlmbWJMdy
	 QjN9JieK3mSV/5brhu7+0Kc36S6AzXedYcMjNXQ7LI6O0kqrQ2o15z9vSwUUKmQyjjtJq
	 SeI65M9Mm0r08UN+VEP5colfihEPbmDAWAygIN4fZB9lzip66GVkghTpgW1Ej+Q+9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FmgrtmN/ENufoj2Nete+wXycg/uMHO/8tlHw3w/UDQM=;
	b=2G34HiiaFF+iYwsBRHkEHT+6MkGdfmhT689MmIWWHpnFeS2CkP4yMfBgUu6bLbPpwY9s
	 mQjaao3pPfSsMhcEPJ2oOTHGfRf4HoDu4KQ+7FkjNmQy0Y8gVRnHDhxZ8gfyqKTOKS33n
	 MJEfCTnVpxvmpxvgYST5OU5T5GiehW1erS3nRyXMNoUr8iLBKIpDQ/+0Bjcoxcehu/BM+
	 tjnk/WmEnHl2nQxoJHq6r+cxruXROSOaA7JFBynnOmhQXHNJwX0PJf94GAkJhTli6OGWR
	 019M1tlpFsSEwIhmwic1cvmEZ1HdLDTBICGcy9zGxDVh/A1xMTi78Hh3DvEDJ8bX86Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3fZoaY3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68BC606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T3fZoaY3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BF71F000D9;
	Tue, 22 Dec 2026 17:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959341;
	bh=FmgrtmN/ENufoj2Nete+wXycg/uMHO/8tlHw3w/UDQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T3fZoaY3ajQ5nb1S2qmsw9T9Imyi42u2JUJ9hnExz0mqqo9C4w5sQwcVCBmd27zZO
	 djnP6hK7892maDQC3n+2Yad23dvUGgYNUcrMngx2yB7ptcjKjdv4bfdH3FFQuq0xdF
	 hLbMT34JX52CEezbzalcaNnd+0K54lzFinXDJ7JYZyDYBF4+KRq3Lb/zEJ7FF9TxVN
	 l0lALqkQuDFpyQ9mWv7MAciF0VT47lL5mhA6A3ukUhKlNhhn0m4U2S5YJOhHogrlOD
	 zHCu5JPvHAZ8TkomtginZE4Tvce6Sl4637TX2jNgECY02vT5IKOEZ/ymOOIBoWhmqG
	 F9PDOu0aHIRjQ==
Message-ID: <sashiko-outbox-284679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/16] ntfs: zero what a compressed write leaves
 before it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-14-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
 <20261222-b4-ntfs-compress-fix-v8-14-5d8186590318@proton.me>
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
Date: Tue, 22 Dec 2026 17:09:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_compress_zero_gap() doubles compressed writes and
  vmap churn
- [Low] ntfs: ntfs_range_has_clusters() unconditionally takes mrec_lock
  and write lock
--

commit d38d1bfacbb6c1e53196ee05da71e1d65bca804e
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero what a compressed write leaves before it

This commit adds ntfs_compress_zero_gap() to handle compressed writes past
ni->initialized_size by rewriting the compression block containing the old
initialized size with trailing zeroes and punching out any allocated
compression blocks between it and the write offset.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 0f12beffcef2f..d3fa1eb4e9949 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1615,6 +1615,66 @@ static int ntfs_write_cb(struct ntfs_inode *ni, lo=
ff_t pos, struct page **pages,
>  	return err;
>  }
> =20
> +/* Return 1 if [@start, @end) has clusters, 0 if not, or an error. */
> +static int ntfs_range_has_clusters(struct ntfs_inode *ni, loff_t start,
> +				   loff_t end)
> +{
> +	s64 vcn =3D ntfs_bytes_to_cluster(ni->vol, start);
> +	s64 end_vcn =3D ntfs_bytes_to_cluster(ni->vol, end);
> +	const struct runlist_element *rl;
> +	int ret;
> +
> +	mutex_lock(&ntfs_base_inode(ni)->mrec_lock);
> +	down_write(&ni->runlist.lock);
> +	ret =3D ntfs_attr_map_whole_runlist(ni);
> +	for (rl =3D ni->runlist.rl; !ret && rl && rl->length && rl->vcn < end_v=
cn;
> +	     rl++)
> +		ret =3D rl->lcn >=3D 0 && rl->vcn + rl->length > vcn;
> +	up_write(&ni->runlist.lock);
> +	mutex_unlock(&ntfs_base_inode(ni)->mrec_lock);
> +	return ret;
> +}

[Severity: Low]
Can ntfs_range_has_clusters() avoid taking mrec_lock and an exclusive
runlist.lock when the runlist is already mapped?

Once NInoFullyMapped(ni) && ni->runlist.rl is set,
ntfs_attr_map_whole_runlist() is a no-op, yet taking down_write() here
stalls against concurrent splice() readers holding down_read() across
disk I/O in ntfs_read_compressed_block().

Checking NInoFullyMapped(ni) && ni->runlist.rl under down_read() first,
as ntfs_allocated_end_on_disk() does, avoids both locks in the steady
state.

[ ... ]

> +static int ntfs_compress_zero_gap(struct ntfs_inode *ni, loff_t pos)
> +{
> +	loff_t cb_size =3D ni->itype.compressed.block_size;
> +	loff_t init_size =3D ni->initialized_size;
> +	loff_t start =3D round_up(init_size, cb_size);
> +	loff_t end =3D round_down(pos, cb_size);
> +	struct kvec zero =3D { page_address(ZERO_PAGE(0)), 1 };
> +	struct iov_iter iter;
> +	int err;
> +
> +	if (init_size < start && start <=3D end) {
> +		err =3D ntfs_range_has_clusters(ni, start - cb_size, start);
> +		if (err > 0) {
> +			iov_iter_kvec(&iter, ITER_SOURCE, &zero, 1, 1);
> +			err =3D ntfs_compress_write(ni, init_size, 1, &iter);
> +		}
> +		if (err < 0)
> +			return err;
> +	}

[Severity: Medium]
Does this unconditionally rewrite the tail compression block on every
sparse extending write, even when Linux already wrote it with trailing
zeroes?

For a workload doing 4 KiB writes spaced 64 KiB apart, each write leaves
ni->initialized_size inside the block it just wrote with zeroes to the
end. The next write still sees clusters in that block and recurses into
ntfs_compress_write() before the outer workspace is allocated.

That doubles the work per write: two ~40 KiB compress_context and page
allocations, two vmap()/vunmap() cycles, two LZNT1 passes, two
synchronous bio writes, and two full mapping-pairs rebuilds.

Tracking whether the tail block may hold unzeroed data past
ni->initialized_size and reusing the outer workspace when a rewrite is
needed would avoid this write amplification and vmap churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v8-0-5d8186590318@proton.me?part=3D14
