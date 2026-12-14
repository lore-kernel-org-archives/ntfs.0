Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227301;
	b=4daj6GlrvsNyfM6ES2EIJMPZkp79BCYfv2rsGUx1IjVgV4RhHy0naQ+GHLwTVra8MIoL
	 wXOUZAToAkPqkJxZKLrHErTl6kvbe0cT/1J3cmOMlExywAZ4c5Kt89SRRx5TXIdHgxb+1
	 IOc7VMwxMCnvGOEKNER4CbrG91v7I8LhPTlZEidvhgxPN/iIfHiwuXk5Ggvil8bDJLQ4E
	 FJL+qTfmtO2tfM6mfuFbeQ0ElKVDoA7AfSTY9fno7CRnWsQTw+rD6tLQL7+d7Vr1SqAoh
	 gaepdxjDkWSHRZQ1ZFwUlzbi3Y5voa1irAW3rqzkDAVtIRzssRMJmH6zarAlrmIvVLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tMsX4q9s7MJZhG06GSgMOHFrDUaDg6sxzI8bJvyavu8=;
	b=LKof0Ysd2LKGkz7JUp7o3kYxqm/+R5wCiUlH1elqXzUXmp6LHKH33+mqlqzf0eDZ539P
	 77X7mM/YMH+y2o7iMmggXGGXVJ533X8oYsA14Gu0v3S5fyTXqiDIheZbZUH+Tve9N0uPQ
	 MUmnWSk8DH9cTcYiQFkGOSHx7N4f1Hdi9qUHThBW7sfSicN0njj76Lo1K0I1bumV4W03w
	 RNGrLV+iXK2oWrqkH1vPhr+w+b1di99tihxv8IMZlkIIL1YlOyMkiA1R/LET1Ziay04AY
	 xJxsdN2R139HFC2l80yyqMUAv4O2B7f/rv5OsDRoDCzz2Jq5O3AUvzSUhJTZ9RzzC0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeADsf5p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8564606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeADsf5p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 502CC1F00936;
	Mon, 14 Dec 2026 05:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227301;
	bh=tMsX4q9s7MJZhG06GSgMOHFrDUaDg6sxzI8bJvyavu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FeADsf5px3TtSyhMjkgn85WEXkzTPAjxgDk7iRXv9bUKR/eQV5aCBiCO3nFRT2x1z
	 WTzNxb590DioAv2Xhfvc6uARgaqQG0DIdx9hOvkXNtY2Ut3sbQORVdJNHrhIjNug3U
	 6PnMOXT0uYgQuoA6chkv9vSuu1QVT+NeNPC/N6QKe/aIG2ECa3WwegAeA8hqz73gQO
	 ra+cNzF7opBN5A8Emfe/hsRq10D3M+QOyJiHzoe8P8lUNpSRHOpFoBnp2jRhssWvMg
	 m6YTfb67YYaHSmZMlsARKx1pPxZkjfZEbR1fXTs65GIs/Tl+UTnS/Stzged57gaTvB
	 X2lMMeWK4uLdw==
Message-ID: <sashiko-outbox-267853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/16] ntfs: trace MFT record allocation and I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261214053715.1367049-6-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
 <20261214053715.1367049-6-dand_wu@163.com>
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
Date: Mon, 14 Dec 2026 05:48:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: overly complex 5-argument ntfs_mft_error_class trace event
  signature
--

commit 3f299644777cb6991cd05e7d3fc9325b6db4a596
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace MFT record allocation and I/O

This commit adds tracepoints for MFT record mapping failures, allocation,
freeing, writes, and write I/O completion.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index 35ba1df9cb326..c9f8270135a38 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h
> @@ -424,6 +424,128 @@ TRACE_EVENT(ntfs_write_inode_enter,
>  		  __entry->sync)
>  );
> =20
> +/*
> + * Use inode identity when supplied, otherwise the explicit volume/MFT n=
umber.
> + * Mapping passes its pointer result; other operations pass an errno.
> + */
> +DECLARE_EVENT_CLASS(ntfs_mft_error_class,
> +	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
> +		 u64 mft_no, const struct mft_record *mrec, int error),
> +	TP_ARGS(vol, ni, mft_no, mrec, error),
> +	TP_STRUCT__entry(
> +		__field(u64, mft_no)
> +		__field(dev_t, dev)
> +		__field(int, error)
> +	),
> +	TP_fast_assign(
> +		__entry->dev =3D ni ? ni->vol->sb->s_dev : vol->sb->s_dev;
> +		__entry->mft_no =3D ni ? ni->mft_no : mft_no;
> +		__entry->error =3D mrec ? PTR_ERR_OR_ZERO(mrec) : error;
> +	),
> +	TP_printk("dev %d:%d mft_no 0x%llx error %d",
> +		  MAJOR(__entry->dev), MINOR(__entry->dev),
> +		  __entry->mft_no, __entry->error)
> +);

[Severity: Low]
Could ntfs_mft_error_class take (struct ntfs_volume *vol, u64 mft_no,
int error) instead of five arguments?

Every caller in fs/ntfs/mft.c already has vol, mft_no, and the integer
errno in scope (map_mft_record() only traces on the IS_ERR(m) path), so
all call sites end up passing two or three dummy NULL/0 placeholders.

The nullable pairs in TP_fast_assign are also easy to misuse, since a
NULL ni and vol dereferences NULL and a non-error mrec silently masks
error.  Simplifying the signature to (vol, mft_no, error) removes the
placeholders and branches, and matches ntfs_mft_free_enter().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214053715.1367=
049-1-dand_wu@163.com?part=3D5
