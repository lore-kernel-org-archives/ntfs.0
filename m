Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798000;
	b=kPTmb+5Wymx9kHHngW4pWBl2ll4yPDTM2Vk8/F7Nti/HbT4538ra8CcgSzvtG4sEr6P7
	 jTwEDpS1TQqg02msoeF4yD1GIJ8KEGj8pAtWfj+EftGEyiaw94sEhoqNJtkyfzy0PBrl+
	 GSeMD3uxw2MKRUW+WRHwpPsXA+Vbbxyh2PEA9hxcnXJjUUjroDEWxv96W7cJ8oejoYNYj
	 zGnU1LUNkMqWmHrToC7g6AEXh7bFFV728oQlGsuzdBisB6Jm15d2mal3It4J6sEeU1jVa
	 Je8zdrdM/Z4Q/6igWhpalELt6JbFepe0DPUCSobWIOQaNWjX5vJJny1s1cJGBIYlnFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jmS1BzGo5fpWsfbyZChoPJWx0iCL12pPHfgIjPvFBd0=;
	b=cQ/BU5Hah0AaYC3qtLqjefFs8OhXLHViv47Rb1E2UJmpSxVSaQKhLoRzK93TLsVIa2km
	 YtQt83abdnUHV4CWPNg5n51Gjuuu2uHnk8Bd+166OAi0zSzu7EhEw4fz//sJVOusIrFuL
	 XQlpI18d7ESCFM5UeGIRjRH9NMUNs3gHAIfsQR6sRJl/lv5cKqKtS9XMiJJE/qbdTRpCz
	 LJrtbPATFlDien86OygDDuQQp/2ftuYASAVD9ynJxfQa2TIgtBKa86VK3WfAiDMkxn7EG
	 56pebqNPo4vS1CS1OKLQMVuCabqldGd89hBHhFbJJR6IfYkM82b0+3oowDuJWtPiq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYZcFoe1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12D2606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 06:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UYZcFoe1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447D01F0092B;
	Wed,  9 Dec 2026 06:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798000;
	bh=jmS1BzGo5fpWsfbyZChoPJWx0iCL12pPHfgIjPvFBd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UYZcFoe16u1s0DpmFB6pt8f7PTuYFG6aRngBjXq3XUPiTD08OdNXK/vTIrN5k/iKg
	 y6afnA0LO3wZta1g914TKwGOnhdYGrZzGmnezzuymIjoQG4ln3RAijFfEVJA7gFhM6
	 EyTx4ARIqCi8dSsXz7TFlDNS3gorCAO2hxLeQIrYcHwDM8Av239OVzS68XXbJ8LcTp
	 oDcEyrIbnNRTgVp/RMByzc4cPJX17KhC+TLc8zHmWH41fNYOYh86Ik5lzsHVUy7rbI
	 xmAcrGwX496u3ZDXm56wonMLA1d8j09mUaR6FOc5Rmw79PSTf08DS9uppMVLIH2h/a
	 lMH0KysUF0WMQ==
Message-ID: <sashiko-outbox-258130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: hold WOF stream references while reading
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209061256.3590483-1-shawnq1@163.com>
References: <20261209061256.3590483-1-shawnq1@163.com>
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
Date: Wed, 09 Dec 2026 06:33:19 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: ntfs_stream_claim() breaks reads of open unlinked WOF
  files
- [Medium] ntfs: ntfs_stream_put() race lets WOF read_folio steal stream
  removal
- [Low] ntfs: Fixes tag cites WOF commit instead of named-stream removal
  commit
--

commit 7138fdea5841f899607a4eb304d9313a569dc794
Author: Shawn Shao <shawnq1@163.com>

> ntfs: hold WOF stream references while reading
>
> The WOF reader looks up the hidden compressed stream with ntfs_attr_iget()
> but does not take a stream reference. Named-stream removal uses
> stream_open_count to determine whether it can free the stream, so it can
> remove the backing stream while a WOF read still uses its runlist. A
> concurrent removal can free the stream's clusters while the read uses the=
m,
> so the read can access data through stale cluster mappings.
>
> Hold a stream reference while the WOF reader uses the backing stream and
> release it when the read completes. This makes the existing named-stream
> removal protocol cover WOF reads.
>
> Fixes: 2bef615ebf28 ("ntfs: add non-resident WOF decompression")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Should the Fixes tag cite commit 48996054b706 ("ntfs: add named stream
ioctls support") instead of 2bef615ebf28 ("ntfs: add non-resident WOF
decompression")?

At 2bef615ebf28, named-stream removal, stream_open_count, and stream.h did
not exist yet, so the concurrent removal race was introduced in
48996054b706.

[ ... ]

> diff --git a/fs/ntfs/wof.c b/fs/ntfs/wof.c
> index 294dbe5d711f7..72cf064dbcf2e 100644
> --- a/fs/ntfs/wof.c
> +++ b/fs/ntfs/wof.c

[ ... ]

> @@ -685,6 +687,9 @@ int ntfs_read_wof_compressed_block(struct folio *foli=
o)
>  		err =3D PTR_ERR(wof_inode);
>  		goto out;
>  	}
> +	err =3D ntfs_stream_claim(wof_inode);
> +	if (err)
> +		goto out_iput;

[Severity: High]
Does calling ntfs_stream_claim() here break reads of open, unlinked WOF
files?

When an open WOF-compressed file is unlinked, ntfs_delete() sets
NInoBeingDeleted(ni), drops i_nlink to 0, and via
ntfs_cleanup_deleted_inode() clears the stream's i_nlink and marks active
streams unlinked, while keeping the stream intact until final eviction.

A later uncached read on the open descriptor then fails in
ntfs_stream_claim() with -ESTALE, either via NInoStreamUnlinked() or
ntfs_stream_inode_validate():

fs/ntfs/named_stream.c:ntfs_stream_inode_validate() {
	...
	if (!NInoStreamUnlinked(ni) &&
	    (!vi->i_nlink || !VFS_I(base_ni)->i_nlink ||
	     NInoBeingDeleted(base_ni)))
		return -ESTALE;
	...
}

This is a regression for open-then-unlink reads (failing with -ESTALE) and
mmap faults (delivering SIGBUS).  Because ntfs_remove_named_stream()
already rejects removal with -ENOENT when NInoBeingDeleted(ni) ||
!VFS_I(ni)->i_nlink under base_ni->mrec_lock, the WOF reader can allow an
unlinked base inode.

[ ... ]

> @@ -745,6 +750,10 @@ int ntfs_read_wof_compressed_block(struct folio *fol=
io)
>  				   folio_size(folio));
>  out_free_input:
>  	kvfree(input);
> +out_put:
> +	put_err =3D ntfs_stream_put(wof_inode);
> +	if (!err)
> +		err =3D put_err;
>  out_iput:
>  	iput(wof_inode);
>  out:

[Severity: Medium]
Can ntfs_stream_put() here steal ntfs_stream_finish_remove() from a
concurrent stream removal?

ntfs_stream_put() decrements stream_open_count outside base_ni->mrec_lock
before testing NInoStreamUnlinked(), which opens a window against
ntfs_remove_named_stream():

CPU0 (ntfs_read_folio)            CPU1 (ntfs_remove_named_stream)
ntfs_read_wof_compressed_block()
  /* holds folio_lock(folio) */
  ntfs_stream_put(wof_inode)
    atomic_dec_and_test(count)
    /* count: 1 -> 0 */
                                  /* holds mnt_want_write */
                                  mutex_lock(&base_ni->mrec_lock)
                                  /* sees stream_open_count =3D=3D 0 */
                                  NInoSetStreamUnlinked(attr_ni)
                                  mutex_unlock(&base_ni->mrec_lock)
    NInoStreamUnlinked() =3D=3D true
    ntfs_stream_finish_remove()
      mutex_lock(&base_ni->mrec_lock)
      cmpxchg(count, 0, -1) wins
      mutex_unlock(&base_ni->mrec_lock)
                                  ntfs_stream_finish_remove()
                                    cmpxchg(count, 0, -1) fails
                                    return 0
                                  mnt_drop_write()
      ntfs_attr_rm()              <-- mutates fs without write protection

If CPU0 wins the cmpxchg, CPU1 drops write protection and returns 0 to
userspace early, while CPU0 runs truncate_inode_pages() and ntfs_attr_rm()
under folio_lock(folio) without freeze or read-only protection, allowing
metadata writes after a concurrent FIFREEZE or read-only remount.

In addition, any error from ntfs_attr_rm() is lost by the remover and
propagated via put_err into the completed folio read, clearing uptodate
and failing the read.  Decrementing stream_open_count under
base_ni->mrec_lock (or releasing the WOF claim without invoking
ntfs_stream_finish_remove() from read_folio) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061256.3590=
483-1-shawnq1@163.com?part=3D1
