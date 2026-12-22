Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945109;
	b=lsztvr2FWDG5iQ1stEj99O6EZGGdSAXA6Ab0UOjcpj086oMmkjxz3IBGcnoI5RK9GTyL
	 2izwLL9yI0OLXOogM0i9n6gw3+TGcWBltf05vkAQe5c8UBEWgYH3L+Y65ZVKzx5FaGN8g
	 qfn2xcFnlJJGWHWoSr+zAaR0tNdR8M+MfeKIVeVuZsxvQXXXsFh+R6C92JBfroYqQxb5m
	 R/HeHVLsWGVJ6HBipLQKAAlnHhZu1vrbLDaDW6Az8KER02n6P60r8cx8cSM9ezxQM/io4
	 ghdlU73CQjRJl6zuW9o6yoqg4Ywm9w/csNqgOeW6Zfx0DN5ofgqU7i/UaYvI0e8+sCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qVHBpY7qHYn0nGeVL53vkytXaml9hqgm6F+A7uW/hk0=;
	b=m54mNfC8zb5FsMOLRp6JL7BBUnoMS6RRH/Z8pcubQIfm14qazdB/1LxeMyaW8iFH61L2
	 JSNzBzR0Qt3EHRNpwIaHkWVhtiwZJWIAvjFQeVMYdyE1PDdxxDleOfvbHpAQbm6t8LLW2
	 8r/yElTFYb9oOJzPKVpijZUq9poNPR8fXzbyBdD32VHjWgVrs2DeDHnPT0jJlxB7kPcxk
	 oFukz/XfoFLLbRrCEhAQjUEBVAlA3dimhvjYUoU6kVw432vqT+VCSvbFiRMyT/XkR0Mll
	 LlXxbFVxtjqHXwY7I1Cp2PY9HO+85/7xb9BAL53XicYv78oozAxCcYBwd3pVpNvfuvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmtx0fSz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125DE606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 13:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmtx0fSz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C31101F000D9;
	Tue, 22 Dec 2026 13:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945108;
	bh=qVHBpY7qHYn0nGeVL53vkytXaml9hqgm6F+A7uW/hk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dmtx0fSzEEPHlH4u8huH1fXC7713cc9tmohwJ1NxuNVcH8msHB3/jYnlJkF5bqIhf
	 p2/XPPHHEZvKaLPTzZYwZz8SgFs8UbRg+j1WQ0N52Sl6DMXce4CF0oQTZ17hJFyNPc
	 2dcLyOUPm7qGiUJwKDTbPkNjtcnB4mUFY/bypApkuHqO3frCElw2nK7Gv8nc3S/x9g
	 0HemyKKTegbnkmeRVJP372e/DNa7cjzsdKodq7/qyNwEE8U6yheepJMKm1TTvvU3Sv
	 gCaW81Z6iiPK6d3ooo339sWY1cc/1ZrEfcLVEHjLKyH5PzJzUk8jap1qwxfKbsnG88
	 3vdnjMv3b+vqw==
Message-ID: <sashiko-outbox-284363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/9] ntfs: return an error from readdir when the
 index cannot be read
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-6-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
 <20261222-ntfs-metadata-folio-nofs-v6-6-47e4585bdaf1@proton.me>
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
Date: Tue, 22 Dec 2026 13:11:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_readdir() returns prefetched error when dir_emit()
  stops early
--

commit 672017093bce96296b6cb5a19d76a3738249b3ec
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: return an error from readdir when the index cannot be read

This commit propagates errors from ntfs_readdir_fill() and
ntfs_index_walk_up() instead of treating them as end-of-directory.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index f0305af956471..e8d87707e1a83 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -1124,6 +1124,10 @@ static int ntfs_readdir(struct file *file, struct =
dir_context *actor)
>  			       fn->file_name_length * sizeof(__le16));
>  		}
>  		private->curr_pos =3D actor->pos;
> +		/*
> +		 * getdents() drops an error if it returned names. The next call
> +		 * then starts after them and meets it again.
> +		 */
>  		if (err || stop || private->end_in_iterate)
>  			break;

[Severity: Medium]
Should err be cleared when stop is true?

If ntfs_readdir_fill() buffers one or more valid entries and then hits an
error on a later entry, ntfs_filldir() can stop early before reaching that
failing entry.  The loop clears private->end_in_iterate in that case, but
leaves err set and returns the prefetched error anyway.

In getdents64(), if the first entry fails in filldir64() (for example with
-EINVAL on a too-small buffer), returning a negative err masks buf.error
because getdents64() only copies buf.error when iterate_dir() returns
non-negative.

In-kernel iterate_dir() callers that stop early, such as smb2_query_dir()
and nfsd_readdir(), also fail the whole query instead of returning the
valid entries already collected.

Clearing err =3D 0 when stop is true avoids both problems while leaving
private->key and actor->pos at the last emitted entry, so a later call
still encounters the error when it reaches that position.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v6-0-47e4585bdaf1@proton.me?part=3D6
