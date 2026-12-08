Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694384;
	b=p8RKcaymkej2EZ0OAJtdcWmyIqGufXCKLGh7pYZFRzR4HlCHctjMtxrOy3HWssI/KB63
	 3WETjS6KUNxBgC/0o9KEoRyeDNZBaKUKK7ydpfN6zPs9iz8Y0w5Dc2ljmz6GZ+SMaeduR
	 FkP3csqtTRVGJk5PFwB7yRU8FhZ4mi2DMHQX9dePqJr73FvJjyB5y8//2SxpZBRXEAOct
	 xS5YAv6OqmcTJ0EIf5dgrKMOxBLoB8Nlj8HgZRHAEbDpqT1Ocvsb3PaF99eeoTPP3tLPM
	 qYsdmlCb6w+9f5V8+u7RLSEBziJFjYxNIsbcOTs7xHV97A5d82Gp8i8bosVLVOv4QJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7cGzh/FatWUG1zgMQsWPTmKHklS+/H8pQ2NOA4Nybic=;
	b=qbOM7EkRlG3RFXnF8cL93/i/Xtbuiuc1/3yQFSsH5fqOdIaveUVddXm7H9dbDgYhhBNO
	 SdTHtz6Xet5ruUtTNXeuh87s1EZdCHnSL1Y1zsqp9emGAe6dVA7D+nqGuke0hAHTnCWBs
	 jQrdvAhtrjx7Q4r1EiuW73xu806mUYyvtR8EjuWmevY+dON+dZLXOb9MRF8srGyPio5O/
	 e2V8WKfFvKfDBThakESF6E6BeWLd70JtN1CS0Qmmo7GVXyv/mjOg6IsI4v2PvUmFh2+N5
	 0uZnJ1iJYxdejxNyMRZF0p5EG2pGUkbm0GC36nc0ePHgEjZcmu+0yA4bpq4z6Huc0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkH75mns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25212606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 01:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkH75mns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24571F0092B;
	Tue,  8 Dec 2026 01:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694383;
	bh=7cGzh/FatWUG1zgMQsWPTmKHklS+/H8pQ2NOA4Nybic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nkH75mnsyXHsiUYOyqrgMW5kPwtzDjmBnRfLWpEI9a5tKO3/N9rVCvlEqzX6Aj+tj
	 TFDlqZ0zXI5MXjLHUNp5KQLrWOn7tnpS52bJXhJXe+NmSuE54D9nn9MzPDw1Wv5fOL
	 wcIYh/IlJZ9jnQYJ8D5yMfM8OeoemuNgE0ZGeYqZOaoQ67Nsps7OuyMWIEWIZLJkoW
	 YBWHgE/4cUTAmh//RHmeACZGqraA4Y0zJM/6OPMbFsFsVTBohwzXahITwqM/0BIZ0w
	 YSU+L3ic9xdigwFn7KZmYgWtYbFYPA+T9fn8Gd7LRaq8GZKefW7sh94gci7l+H6DmX
	 DBSgNzLnxs2dQ==
Message-ID: <sashiko-outbox-255554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: enforce the immutable flag on writes through open
 files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261207144346.4092768-1-shawnq1@163.com>
References: <20261207144346.4092768-1-shawnq1@163.com>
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
Date: Tue, 08 Dec 2026 01:46:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: IS_IMMUTABLE() check placed after
  generic_write_checks()
--

commit 078a59e6e1a6d8312c5c8e2a4da63a1539440078
Author: Shawn Shao <shawnq1@163.com>

ntfs: enforce the immutable flag on writes through open files

This commit checks the base inode's immutable flag in ntfs_file_write_iter()
and ntfs_filemap_page_mkwrite() to reject writes through already-open
descriptors and shared mappings.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5ab0e3437d671..a01f9a4be1621 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -880,6 +880,11 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, str=
uct iov_iter *from)
>  	if (ret <=3D 0)
>  		goto out_lock;
> =20
> +	if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni)))) {
> +		ret =3D -EPERM;
> +		goto out_lock;
> +	}

[Severity: Medium]
Should this IS_IMMUTABLE() check be moved before generic_write_checks()?

Because generic_write_checks() runs first, a write at or beyond RLIMIT_FSIZE
hits generic_write_check_limits(), delivering SIGXFSZ and returning -EFBIG
instead of -EPERM.  Zero-length writes also return 0 via the ret <=3D 0 che=
ck
before IS_IMMUTABLE() is reached, unlike ext4 which checks it beforehand.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144346.4092=
768-1-shawnq1@163.com?part=3D1
