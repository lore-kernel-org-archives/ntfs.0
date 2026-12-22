Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946092;
	b=nA++R17lUZh93BNOOvPdBRNVM0cT1EacLt+rmQbm0XTQ3dIOYltKqIrgonCSShGql9g1
	 L+3z/1HwmlX05l0xuFl+/27del2agX5N0AutV5NbwHwLn+Opi3G12JQTMP/d2EFaPLfAe
	 utIgr2PVTdg8N7inRyi05CDIdyojhlWkmtVaaDUxe2lG6M8f0Glgy8IhkzIG8sFuWF4eY
	 7MpfFBpouW2dDi7xkvXTtrGEpHSSu6eJv6YXPfd4mP1y4vQmD2l7ecW57jiBbZLzQ0WD5
	 Yq2bznvo+3cJLhf/g5fh4bs+TqYQ/W5yJwiocTHT+wKGGlrJMCyTHjX9dC6c8gxtbXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hHHmmeAJO70txgymzjv7mJXiRcMZeyCVP+fQIUO3nf8=;
	b=4ersJLswiOM63cJGkpWwnCyZ6b19B6OZ6LBq1RKNpDoAypSvBCcv3NzGIF2DBvfMY+Aw
	 Jg+QS4bkrYViEH0IrlL3JFKbnIWgwcPXNwVa0ojL8HXud3mj+iO4TWvWEJQcmPnE2dnn0
	 aFz1jSPbEjPRaJiR8lLs6EogekUK3Cxsslo/Yz/se8XNPF7JjDXid2iENa8EYHPtyOO8l
	 K6JPaxEr7Gsy6vpOzR3tB0ivY/faGibkY2rlEqpBjFbfvNVDbiSQVdZAFq/ip/C3tUlqb
	 BEmbwtm6y88x2zgtKqUuN/2fbGLD5FChx3qumcI3U22JJGG/QIeGr5YPdBfRk309Qkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUiLS2Im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B1A606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUiLS2Im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 491881F000D9;
	Tue, 22 Dec 2026 13:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946092;
	bh=hHHmmeAJO70txgymzjv7mJXiRcMZeyCVP+fQIUO3nf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HUiLS2ImKaaM0qt/2O/1w2zS4X4D/Z149GPZVvnwxyd/0/Q9RhdZpy6l90Dg9Rqwl
	 Rejhj/NTOvdLNOJBGZrBL+fha2m8nVMrVCe+M+VT8ZTOUz5cB++lH6hc7URmrpubIt
	 M+wHt0M94gHI6YrjPiyOYA5ZuV1m+3NC77hbejcY6k75Ru6Lz9CIS9jcqeuUNAFBYj
	 PSABLW0aOTHB/ntME9ystddKuc6jFazrA0JzRe169wDP1H/x15DLFkHlymMNh0yRmn
	 29s7iRM49AznN5zIeqE2rryVhtSQEWmv4mfyqItTppUk+9kh15lTjECoYuJF9Y6/ao
	 qtzBkzjRT2i3Q==
Message-ID: <sashiko-outbox-284390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/14] ntfs: do not write uninitialized pages after a
 short copy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-11-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
 <20261222-b4-ntfs-compress-fix-v7-11-f530d07951cd@proton.me>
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
Date: Tue, 22 Dec 2026 13:28:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: ntfs_compress_write() clears PG_uptodate on dirty folios
  before retry
- [Medium] ntfs: ntfs_compress_write() clears uptodate on unmodified
  folios on retry
- [Low] ntfs: ntfs_compress_write() returns -EFAULT instead of -EINTR on
  fatal signal
--

commit d9c97ef9a013930a3385f1c11d36d4cba6a52e5f
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: do not write uninitialized pages after a short copy

This commit retries the copy loop in ntfs_compress_write() when a short
copy occurs on a full compression block or when zero bytes are copied,
clearing full_cb so the next iteration reads the block pages first.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 41de7f5b7a5b1..581d4536a5b26 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -1716,7 +1717,14 @@ int ntfs_compress_write(struct ntfs_inode *ni, lof=
f_t pos, size_t count,
>  			}
>  		}
> =20
> -		if (!copied) {
> +		/*
> +		 * The source can be paged out again after it was faulted in.
> +		 * The pages of a whole block were not read, so do not write
> +		 * what the copy missed.
> +		 */
> +		short_copy =3D !copied || (full_cb && bytes);
> +		if (short_copy) {
> +			iov_iter_revert(from, copied);
>  			err =3D -EFAULT;
>  			goto release_pages;
>  		}

[Severity: High]
Can setting err =3D -EFAULT here clear PG_uptodate on a dirty folio before
the retry?

When an extending write converts a resident compressed file to
non-resident, __ntfs_attr_make_non_resident() copies the resident data
into folio 0 and marks it dirty without writing the new clusters to disk.

On a short copy, release_pages unconditionally calls
folio_clear_uptodate() on every folio, and when full_cb && copied, the
start of dirty folio 0 was already overwritten before reverting.

The retry then calls read_mapping_folio() on the !PG_uptodate dirty folio,
which enters ntfs_read_compressed_block():

fs/ntfs/compress.c:ntfs_read_compressed_block() {
    ...
		if (page) {
			if (!PageDirty(page) && (!PageUptodate(page))) {
				continue;
			}
			unlock_page(page);
			put_page(page);
			pages[i] =3D NULL;
		}
    ...
}

Because PageDirty(page) is set on xpage, ntfs_read_compressed_block()
unlocks and puts it without an i !=3D xpage guard and returns -EIO.
do_read_cache_folio() then puts the folio again, underflowing the refcount
and freeing a dirty folio still in mapping->i_pages (use-after-free).

[Severity: Medium]
Does jumping to release_pages with err =3D -EFAULT also unnecessarily clear
PG_uptodate on unmodified folios when copied is 0?

When copied =3D=3D 0, copy_folio_from_iter_atomic() did not modify any
destination folio, yet release_pages invalidates all pages_per_cb folios
before retrying.  The next iteration then misses the page cache in
read_mapping_folio() and calls ntfs_read_compressed_block().

That forces synchronous block-device reads, decompression of up to 64 KiB,
and contention on the driver-global ntfs_cb_lock while holding
inode_lock(vi), widening the race window before the next copy.  Only
folios modified by a partial copy or a failed write need uptodate cleared.

> @@ -1741,10 +1749,13 @@ int ntfs_compress_write(struct ntfs_inode *ni, lo=
ff_t pos, size_t count,
>  			folio_put(folio);
>  		}
> =20
> +		cond_resched();
> +		/* Start over, and read the pages of a whole block this time. */
> +		if (short_copy && !fatal_signal_pending(current))
> +			continue;
>  		if (err)
>  			goto out;

[Severity: Low]
Should this set err =3D -EINTR when fatal_signal_pending(current) stops the
retry?

Right now err remains -EFAULT from the short copy, so a write from a valid
source buffer interrupted by a fatal signal reports -EFAULT instead of
-EINTR as generic_perform_write() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-co=
mpress-fix-v7-0-f530d07951cd@proton.me?part=3D11
