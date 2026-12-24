Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096665;
	b=FeHYoJ/BUXX42FkghsTr70zevvQ94qMx0OGdqqu4i37cv2wufZtn8QKtd0HROv33h5pe
	 LjZlkRfw76W+YKnd+lyPJfEvOJ26TD0LlKcVTqZW+1B9imk9Z5i64B36v0tkuoxJKnhww
	 hB+phNWDlr5davEg0DfQSJaP9puKEMT3sGN6XdvsVm0r+vfn6be4anNlGM7I93uapY5N1
	 RuWHNHMYTPS6Ke8M7xMuaCN3+e9efD3qd/lsAg3NJWyZHORQRWOyCwa1TeVHj/K0/Ijnm
	 aJBcJpUXqXO1pMdpqFLZ+fNFwp7WlazGS3H2kaeIPc0xmJtlU9QHFC1ah5ZScpzAy+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096665;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O1Zb/uW/Ok/EfF8vrtn9Dbz6TkVzxyxkxB004rPKvzE=;
	b=ov5IFeFqAos3lEAsubKo3l+oT7xwpmJAAbI0lmN5zYCSfUhuDYZESYZQgvdsToXSSP4Y
	 Bf/83diy0vs3MrnNso7QfwZfZJzODTAV5ZuphHc2KiTBnOVxxCrMAgzN0rF/kpSMmUbQX
	 YbYD8Vawr/bvQeXGE6w1EWUROrvLxlBbJ4t70DNQNMJS5eKqDV1gRWu+G/52xBdOqXUFL
	 LXr6G726SkyEAkFreA6iUqKmZsgEcPXmgAcmpq1qprP1or0bclaEyHVDqs/XIfd5xZ2X9
	 +u8qIj1OL0bXSVkaIlqm17QDTQEH+iGsKi0VK3VEn9R5o5cOsuQgdtrCO1WLkIhRiyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2dSG0BC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF842606A321
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 07:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2dSG0BC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6AB61F000DA;
	Thu, 24 Dec 2026 07:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798096664;
	bh=O1Zb/uW/Ok/EfF8vrtn9Dbz6TkVzxyxkxB004rPKvzE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T2dSG0BCbAgDMHc8GDaKHKxj6kwk7gNjueqRnuyUez6SP4GObV2NoxsCNdtVavmEm
	 jfH1gFUXWqilg9vHpk6j1cuboR5pWh6pc7NPaHxS37phdjJDmhJN4qZLeV8Uda3zlX
	 16KxNI6hf+6qI7ZYTYU8Ea84Eo8644PHKgHIofatms/GKor9F4eusrMszE10hVRglU
	 ewvX8C+lo47blgUt1mCjZ2Sr6Gy9fp/geGE2Dmonsw5q2L8XHmnPfqNODLYsZlWmYb
	 jxVn+J9GdGxWf7Eb0w9Fj2SgKsB1k/nBGJmz7l9nyHD+fgOoF91xmZEKo70eStTPZW
	 PF1fNUM5ByK0g==
Message-ID: <sashiko-outbox-286988@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/16] ntfs: trace volume synchronization, shutdown
 and errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dandan Wu" <dand_wu@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224070122.1439722-13-dand_wu@163.com>
References: <20261224070122.1439722-1-dand_wu@163.com>
 <20261224070122.1439722-13-dand_wu@163.com>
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
Date: Thu, 24 Dec 2026 07:17:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: trace_ntfs_error() misses emergency read-only state
--

commit 0ae05e674d724ab01c4c560de1c191d96af732a5
Author: Dandan Wu <wudandan@kylinos.cn>

ntfs: trace volume synchronization, shutdown and errors

This commit adds tracepoints for ntfs volume synchronization, shutdown,
volume flag updates, and error reporting.

> diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
> index 148aef2ecf69d..a2d3f740d04e1 100644
> --- a/fs/ntfs/ntfs_trace.h
> +++ b/fs/ntfs/ntfs_trace.h

[ ... ]

> +TRACE_EVENT(ntfs_error,
> +	TP_PROTO(const struct super_block *sb, const char *function,
> +		 const char *fmt),
> +	TP_ARGS(sb, function, fmt),
> +	TP_STRUCT__entry(
> +		__field(dev_t, dev)
> +		__field(unsigned int, on_errors)
> +		__string(function, function)
> +		__string(format, fmt)
> +		__field(bool, readonly)
> +	),
> +	TP_fast_assign(
> +		const struct ntfs_volume *vol =3D sb ? sb->s_fs_info : NULL;
> +		char *format =3D __get_str(format);
> +		size_t len =3D __get_dynamic_array_len(format) - 1;
> +
> +		__entry->dev =3D sb ? sb->s_dev : 0;
> +		__entry->on_errors =3D vol ? vol->on_errors : 0;
> +		__entry->readonly =3D sb ? sb_rdonly(sb) : false;

[Severity: Low]
Should this use sb_rdonly_any(sb) instead of sb_rdonly(sb)?

When an error occurs on a mounted volume with errors=3Dremount-ro,
ntfs_handle_error() transitions it to read-only via
sb_set_emergency_ro(sb) without setting SB_RDONLY.  Subsequent
ntfs_error() calls on that volume will therefore record readonly as 0
instead of 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224070122.1439=
722-1-dand_wu@163.com?part=3D12
