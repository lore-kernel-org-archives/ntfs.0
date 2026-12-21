Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847623;
	b=BnkwP5QdC8o8tLShgZVr6FjHlio4LjhcgGB7C/7HhnLrn1Ybm8JVjjPrTb0uJwZu69Bi
	 QNwV9u40PxSHVWesMlrfrPm+Ci8trrdCBUNxZB2L06fln7Rrg/Xis8mXMww7o7tbXPI1j
	 +oWfGmwN62W8YlCEZXB2VQy7THiIrfO5z6CEcOhDk7FQr5Moxo2ZERJuKEfAsI3uD56fY
	 7EaoDTMUYjnIXtyY+5HbmzzcTYvdtYGlHFy4A2wl3UXdbJidzn7eUti7uS8tXXpBtPInU
	 rF9L9GSaJsh2ruq3Cb7ghyk689NXqEw9riJXpfZ5PU6Y5VSKNyrr+nPyPHtpfryuzKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CV3/jbu+kDlDVtqDKusB+v87iQ6FK9pVJB/5TJswb9Q=;
	b=iJEcYVOHoXZVKKklginZOVmawXhD9njbf/SAIZRi5qBwYUPK836359xCxflwUADGe8HF
	 Qew3FVzzglmpFtD0atfdc/wTwceR+4U2uenVu5e/geMy457wQF4OwvYAr88Xq33g/qSKW
	 vc4K4QCAnNRiy0UQhAdB31qjFu+S+LRNGPoyvWvc/2RLApdZlP2Soup13ZKMmyZAVleK2
	 +/7/ZQd5peR7mRzyQiTrBi7c3XfcFW9Q0ABwtrX+3q5pdeR9nTPfh6pqP6JCsdkpVvl7B
	 w6VqCjbz0RJrbBvvnA/uQdGe/NPnDrTpQePvRkLLoOQfx+dT0kb35FLVXR2U9TuDK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNt1ZsVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76479606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNt1ZsVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A2BD1F000DC;
	Mon, 21 Dec 2026 10:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797847623;
	bh=CV3/jbu+kDlDVtqDKusB+v87iQ6FK9pVJB/5TJswb9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lNt1ZsVfgFkV/5vJHSOg2D1xkiDCFKNFliNDAdE1BF0Gis3rYzznByKU/4oR84W1k
	 lPuLTPsaJp3zCdCZqmiDKVw3fFEW/FZiPI0ICDd6iXQb3Kc6ijgdEAtTPfh7lZAsXs
	 84I4VF1/YpLVX7yCjhRwJv6KuA/rOjHZbj9NXwzstPZ4RyXQcJzXVT2sYpeeUo5ol1
	 y8oJqX6uy2QOHf+cwYXxeSqEF9QYYJIhQuBqIl7/mBCP2KBDkClllr9hOlEbh3LU5b
	 yZIhM+cK0XFE9aXflRirXnMXH6Vr3fT+t3FQ1dAFH/kY4y71lXn4Wedvod+Q7pKeS6
	 huTDRcSKfRoqA==
Message-ID: <sashiko-outbox-281426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 11/16] ntfs: trace LZNT1 compressed reads and writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221095207.2997647-12-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
 <20261221095207.2997647-12-dand_wu@163.com>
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
Date: Mon, 21 Dec 2026 10:07:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: duplicate TRACE_EVENT definitions for compress enter
  tracepoints
--

commit 47a69ce8816b05d34b9e1fe9da3e561436cc2edb
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace LZNT1 compressed reads and writes

This commit adds tracepoints for LZNT1 compressed read/write entry and
exit paths, along with per-block write results recording uncompressed
and stored sizes.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index e77f9cf97c75f..79fb552886ca8 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -1125,6 +1125,133 @@ TRACE_EVENT(ntfs_index_reparent,

[ ... ]

> +TRACE_EVENT(ntfs_compress_read_enter,
> +	TP_PROTO(struct ntfs_inode *ni, struct folio *folio),
> +	TP_ARGS(ni, folio),
> +	TP_STRUCT__entry(
> +		__field(u64, ino)
> +		__field(loff_t, pos)
> +		__field(size_t, length)
> +		__field(dev_t, dev)
> +		__field(u32, attr_type)
> +		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D ni->vol->sb->s_dev;
> +		__entry->ino =3D ni->mft_no;
> +		__entry->attr_type =3D le32_to_cpu(ni->type);
> +		if (ni->name_len)
> +			memcpy(__get_dynamic_array(name), ni->name,
> +			       ni->name_len * sizeof(__le16));
> +		__entry->pos =3D folio_pos(folio);
> +		__entry->length =3D folio_size(folio);
> +	),
> +	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length =
%zu",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
> +		  __entry->attr_type,
> +		  __print_hex_str(__get_dynamic_array(name),
> +				  __get_dynamic_array_len(name)),
> +		  __entry->pos, __entry->length)
> +);
> +
> +TRACE_EVENT(ntfs_compress_write_enter,
> +	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t length),
> +	TP_ARGS(ni, pos, length),
> +	TP_STRUCT__entry(
> +		__field(u64, ino)
> +		__field(loff_t, pos)
> +		__field(size_t, length)
> +		__field(dev_t, dev)
> +		__field(u32, attr_type)
> +		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D ni->vol->sb->s_dev;
> +		__entry->ino =3D ni->mft_no;
> +		__entry->attr_type =3D le32_to_cpu(ni->type);
> +		if (ni->name_len)
> +			memcpy(__get_dynamic_array(name), ni->name,
> +			       ni->name_len * sizeof(__le16));
> +		__entry->pos =3D pos;
> +		__entry->length =3D length;
> +	),
> +	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length =
%zu",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
> +		  __entry->attr_type,
> +		  __print_hex_str(__get_dynamic_array(name),
> +				  __get_dynamic_array_len(name)),
> +		  __entry->pos, __entry->length)
> +);

[Severity: Low]
Can ntfs_compress_read_enter and ntfs_compress_write_enter share a
DECLARE_EVENT_CLASS instead of duplicating the TRACE_EVENT definition?

Both events have identical TP_STRUCT__entry and TP_printk definitions,
differing only in whether pos and length are computed from folio.
Defining them as separate TRACE_EVENTs duplicates boilerplate and
generates redundant format and print callback code in the ntfs module,
unlike the other shared event classes in fs/ntfs/ntfs_trace.h.

A shared DECLARE_EVENT_CLASS taking (struct ntfs_inode *ni, loff_t pos,
size_t length) with folio_pos(folio) and folio_size(folio) passed from
ntfs_read_compressed_block() would avoid the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095207.2997=
647-1-dand_wu@163.com?part=3D11
