Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798001022;
	b=eMuCFrD85Yi9QHo8Wk3TLaxD2C7s5e9PSCvMQQLb1X6DkrZETyENdqksS8L6fGbNwlCX
	 MmVddO5GZzEr+p3R9gj3X4zv/55tmyXPqVqWGl+qfxSd7cGqgEuND8XchRkcwV8cc5ACh
	 DFEHtX92cu0cGeUrGv2WJW7FSuoyouzTx5RPkWPACAIwNjYtSf9eOfYX9pu3yqxJCEhVK
	 x9CtirDV74D3onkXEqHXw1xHtW9iM+xs7i8LbZcqMbEIu3G+rTt/1QSGz2u49mI9LjEQU
	 S9qoioBymSnKW4KDbrjsqpQizx8RYBZ+4lDxebKsR1pdOwEIYJMibkoe7Dn/JUo9FGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hri/sp/96KRO+1xMkXHnZQXvgaBQ3wAQkzBIDS3LbGQ=;
	b=BgBeeUH90bL9oOlr+KEAHR4maaYmJImVPhtelCv38CU6u8HIGquBz9CezQJUsOKPm9bH
	 K4QjwtXmunfNMWNGZTQ64cpDPvoE8VaTdIKxsiVtIlr9fkoT8voXwRtzI4CH9xEunjLPD
	 OW5wlQzxh1FZrEWVi7KVFa49iJXMTOMJMe0KNWiLEyBtgSNz8rjR+OOB2uP/0Ty7SuEhB
	 D92EYUuJ3RNR+m8pG8ClSs0VQ9W/47MUSd/RFjs5cFjqNizAWazdT0EQGJdZTBhA8CsmC
	 8Gz3/ThBOB0jDMjT819AyT2KUOytZhpGLDYeGcqAkLpT3ZpBYPNhlIY2TTe+tgV4ZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzeqaNvj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D96606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 04:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzeqaNvj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7069B1F000D9;
	Wed, 23 Dec 2026 04:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798001022;
	bh=hri/sp/96KRO+1xMkXHnZQXvgaBQ3wAQkzBIDS3LbGQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KzeqaNvjOTrrHUwBt/6DWgWKM2+EEzlc9iXrnSAHP1wey5Y+jmj3qnJA8ThZ8+OKJ
	 XS7wRv69/58sryyiQK9Nik9TafPU4Am09jasibrRWWW6FwHhrh7uXmSnsYe0vnxuwU
	 vsBE9xN5E1U8kpEG3Rc4idhCeWA0kj6CtoNGOoQyBu9mj3mABdthYk/fU7WtNhLy6R
	 yMxZJyhii3B2SsU+HmkN3yr1LiYY80oBFI5Ti/j1hLApiOo7eRK5NnMyGq+qWI8rnT
	 3y4O108lPb1OnC45RJgaaxcbbgO27oMF6agcrurUBt69C/6xrxss0vo6GylvunOnao
	 JfkXiirmRejfg==
Message-ID: <sashiko-outbox-285521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 6/6] ntfs: share the size trim between the write
 path rollbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223040018.1875121-7-zenghongling@kylinos.cn>
References: <20261223040018.1875121-1-zenghongling@kylinos.cn>
 <20261223040018.1875121-7-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 04:43:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_attr_trim_size() commit message and API comment
  contradict code
--

commit 2b09d76fc9578db3602444107fa9e1b3d94a1e14
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: share the size trim between the write path rollbacks

This commit extracts the non-resident attribute size trimming logic shared
by ntfs_write_rollback() and ntfs_inode_rollback_enlarge() into
ntfs_attr_trim_size() and makes ntfs_attr_set_data_size() static.

> The callers keep their own mrec lock, page cache handling and size
> sync: the write path locks the base record and truncates under the
> invalidate lock, while the internal attributes of
> ntfs_inode_attr_pwrite() run under the record lock their callers
> hold.
>
> Refactor only, no functional change.
> Spell out what the helper expects of its caller: which mft record lock is
> held, that the caller owns the folios beyond the new data size (a named
> stream drops them, an internal attribute of ntfs_inode_attr_pwrite() keeps
> them and drains the writeback), that a compressed attribute is not handled
> here, and that the new data size must not fall below the initialized one.

[ ... ]

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index b5a0f4114ab7c..c3d14a96f93f3 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5397,6 +5397,31 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni=
, const s64 newsize,
>  	return err;
>  }
> =20
> +/*
> + * ntfs_attr_trim_size - trim a non-resident attribute without freeing t=
he
> + * allocation that predates the update
> + *
> + * Free only the clusters allocated beyond @old_alloc_size, then set the
> + * data size to @new_data_size.
> + *
> + * The caller holds the mft record lock of the record owning the attribu=
te,
> + * and has dealt with the folios beyond @new_data_size.  Not for a
> + * compressed attribute, and @new_data_size must not be below
> + * ni->initialized_size.
> + */
> +int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
> +			loff_t old_alloc_size)
> +{
> +	loff_t keep =3D max(new_data_size, old_alloc_size);
> +	int err =3D 0;
> +
> +	if (ni->allocated_size > keep)
> +		err =3D __ntfs_attr_truncate_vfs(ni, keep, keep);
> +	if (!err && ni->data_size !=3D new_data_size)
> +		err =3D ntfs_attr_set_data_size(ni, new_data_size);
> +	return err;
> +}

[Severity: Low]
Are the commit message and the comment on ntfs_attr_trim_size() accurate
about its page-cache and locking preconditions?

The commit message says the comment notes that internal attributes keep
folios past the new data size and drain writeback.  That detail is not in
the comment, and ntfs_inode_rollback_enlarge() actually drops folios from
keep =3D max(old_data_size, old_alloc_size) onward with truncate_inode_page=
s().

__ntfs_attr_truncate_vfs() calls ntfs_non_resident_attr_shrink() with
pagecache_truncated =3D true, so callers must drain writeback and drop
folios at and beyond max(new_data_size, old_alloc_size).  Saying only
"has dealt with the folios beyond @new_data_size" leaves that unspecified.

For internal attributes, ntfs_inode_rollback_enlarge() also acquires
ni->mrec_lock (matching ntfs_write_iomap_begin_non_resident()), not just
base_ni->mrec_lock.  Both the comment and the commit message omit
ni->mrec_lock for internal attributes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223040018.1875=
121-1-zenghongling@kylinos.cn?part=3D6
