Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784714;
	b=QF8aG7NWGD4lbIXVixXemCnuNBVBn4ee086idCc64bsYZNVL9NCY71D4oGZ+S6p++L1l
	 z0NGYPceQtnm+5qXOK9UOJpYX0mPN2rEqGZ43BOZUYLUylIiM2gF41POyNDO8B8bn8qyP
	 3u/7v3WshOuiyv0f6VU5T0zusYclhna4Zp4gicyIiAZ0YbZJkFwUA4mz2cvERpgv1Ulwi
	 4DIA2QQ75XBadlTuclYNRIfoql3301rifbilri4gcrmS/fmFlYsPUtFIYk15rEVen66Xy
	 ZQJChDb09Z8ywtnGgCLVYpCW6Gr/TTAaolV86bZWzciKab2sKvpCI/D1QElH6EDkQtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c5Lh4hdZEVjivYvBCslZyp6xo82wyJD6+SCv3RjtJgI=;
	b=i0pjFu6HxcBG5GBK2VHSR0Y5GipAbWnUwbQkT1a119J5By+IMKOquhHMW2pzZf8Yld7d
	 w+tkZrWQuZ79/0maFnIQ4w7fXN4pRJ4CxJtnlpGDbC5ZiU1AVutqhAPODPRWPbbtksEkJ
	 RSbu/IM7taJlXn42WdUY7txr1vFGIB9fwgL0qwFiLb6XIUrUpoR1Kh4G0e3HY1pBP0Hw5
	 eZ3Gj0hnbSei8eLJC6PppWY2EaFa4lhlvNP6HHWj2bYw0JFXeETcwBuFSMK89478qqp/E
	 pKq9qV1fLUP06lC9cQpO+vejknr/1ClhnJM9ctaR1LqIwI3f/LGnjS6bNS1YmNCghfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYmoSpnW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820C9606A32D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYmoSpnW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F0C41F00A06;
	Wed,  9 Dec 2026 02:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784714;
	bh=c5Lh4hdZEVjivYvBCslZyp6xo82wyJD6+SCv3RjtJgI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FYmoSpnWNr+82VuFZKbvVXXdQD2oOgkfhg1sAuGqW36RuTeJz4qhf7wz6EU3jUmSP
	 XWw7jnuPnH58aSQTJsii7Fg4i363RqsFJ38pnatuuE1cWOMg08XE1OM7OKMphb1YTz
	 1XopbxVYCBKPArUiBWdkI680Vnx3wUMqK3N3nMBIamzb62JwYx5yrOxgwLRpbqLmfu
	 QZXk5dZRUugXk7JDwFHhcvLbcCr5Wq+zotngdKx8vtRmfcvSXpxU3DjFkTPA07JqZQ
	 gR/ID0d1uPp4HRqSu0apTh1YVQSQ8wNr5IToQgECPHpZYzCzvdVPzC9btK++wA021r
	 2OfgPJky9oaqQ==
Message-ID: <sashiko-outbox-257913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/16] ntfs: trace MFT record allocation and I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261209023610.1469006-6-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
 <20261209023610.1469006-6-dand_wu@163.com>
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
Date: Wed, 09 Dec 2026 02:51:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: duplicated TRACE_EVENT definitions for MFT tracepoints in
  ntfs_trace.h
--

commit da01a5600e66ec3e373d6c21614aae59a2ca9b91
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace MFT record allocation and I/O

This commit adds tracepoints for MFT record mapping misses, allocation,
freeing, writes, and write I/O completion.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index a6470aa53d104..3a6ad718047fa 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -428,6 +428,153 @@ TRACE_EVENT(ntfs_write_inode_enter,
>  		  __entry->sync)
>  );
> =20
> +TRACE_EVENT(ntfs_mft_map,
> +	TP_PROTO(struct ntfs_inode *ni, const struct mft_record *mrec),
> +	TP_ARGS(ni, mrec),
> +	TP_STRUCT__entry(
> +		__field(u64, mft_no)
> +		__field(dev_t, dev)
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D ni->vol->sb->s_dev;
> +		__entry->mft_no =3D ni->mft_no;
> +		__entry->error =3D PTR_ERR_OR_ZERO(mrec);
> +	),
> +	TP_printk("dev %d:%d mft_no 0x%llx error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->mft_no, __entry->error)
> +);

[ ... ]

> +TRACE_EVENT(ntfs_mft_free_exit,
> +	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
> +	TP_ARGS(vol, mft_no, error),
> +	TP_STRUCT__entry(
> +		__field(u64, mft_no)
> +		__field(dev_t, dev)
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D vol->sb->s_dev;
> +		__entry->mft_no =3D mft_no;
> +		__entry->error =3D error;
> +	),
> +	TP_printk("dev %d:%d mft_no 0x%llx error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->mft_no, __entry->error)
> +);

[ ... ]

> +TRACE_EVENT(ntfs_mft_alloc_exit,
> +	TP_PROTO(struct ntfs_volume *vol, s64 mft_no, int error),
> +	TP_ARGS(vol, mft_no, error),
> +	TP_STRUCT__entry(
> +		__field(s64, mft_no)
> +		__field(dev_t, dev)
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D vol->sb->s_dev;
> +		__entry->mft_no =3D mft_no;
> +		__entry->error =3D error;
> +	),
> +	TP_printk("dev %d:%d mft_no 0x%llx error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		 __entry->mft_no, __entry->error)
> +);

[ ... ]

> +TRACE_EVENT(ntfs_mft_write_exit,
> +	TP_PROTO(struct ntfs_inode *ni, int error),
> +	TP_ARGS(ni, error),
> +	TP_STRUCT__entry(
> +		__field(u64, mft_no)
> +		__field(dev_t, dev)
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D ni->vol->sb->s_dev;
> +		__entry->mft_no =3D ni->mft_no;
> +		__entry->error =3D error;
> +	),
> +	TP_printk("dev %d:%d mft_no 0x%llx error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->mft_no, __entry->error)
> +);

[Severity: Low]
Can ntfs_mft_map, ntfs_mft_free_exit, ntfs_mft_alloc_exit, and
ntfs_mft_write_exit share a single DECLARE_EVENT_CLASS with DEFINE_EVENT
instead of four standalone TRACE_EVENT definitions?

All four record the same (mft_no, dev, error) fields and print the same
format string, duplicating boilerplate and emitting four trace_event_class
instances where earlier events in this header (such as
ntfs_inode_error_class) share one.

Using a shared class with a u64 mft_no would also keep ntfs_mft_alloc_exit
consistent with ntfs_mft_alloc_enter by using U64_MAX on error instead of
a signed s64 with -1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209023610.1469=
006-1-dand_wu@163.com?part=3D5
