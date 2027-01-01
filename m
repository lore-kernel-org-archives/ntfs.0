Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763269;
	b=yUL2wzucAYDOW2M8UyJshn3uW4rU3yF/135eQbZg2Gf1gZuvrmYMd3VmD2EOaE8XkmS5
	 imMaJYJbYlQ4s1XmcfxXOmBp9XmGbQgjuzQmhCoOhUI6I7CmdPPOBnnjlgKqAxo3OxXTV
	 IT9frL7fURNP2dXZX0XkA0he0ASxbKO1HKBN0ChB9900tCds1JFhnC9TRyl9fBbFY7AU6
	 40sQ0oLA6rGTgurxy6eXTdSRL8hkHY9Y30MIucu7ZkQOmkKeHDsLKExOhnEBxsTQbmEsy
	 8u749jQx54SCnkL0cUaO4iBpEVoiDMd2zH3/fVTDpaqQo4QeBlp69upRZt+XNzRdTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eIzMeIz8FBizBmU6rE6FjCerNjTZVtHr9wyiMk5OXB8=;
	b=lbYLjCVCTeiZsbr4oAUB6GV8Pkeq7vMGooaNByPLhgtyD/a5Lu22+MO656CIbPJFa2Tm
	 fwz0KKPLdd8osmRoObJzjMWTbrSs/PG5KIa79HxzC9bu5y6K5/0pYEkPT8XK9Lg0USlFr
	 eLZgjh6DLwXNjX9mM/GvMLz+Ss3eGpA/+qxT6QotsMjU90mHRdaR2O1ZoBRPtzLimyRv5
	 BFP+U4ZG6vQbOu3tMioQHkQadv6pLrDgPApmyYNBVb5DkOdx1r00j7Pc10NA3F53cKI75
	 HO1uNnPLAwr/j21bHVNnPRgPqbcYnVLjuja77mX+y16wG0joN3eBHCkDdc6DwAzSDmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7JWI+8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7041A606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 00:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7JWI+8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB9B71F000CA;
	Fri,  1 Jan 2027 00:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763269;
	bh=eIzMeIz8FBizBmU6rE6FjCerNjTZVtHr9wyiMk5OXB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a7JWI+8QinrevsFZqB+pNovGL3zDy3ptI1PSQbstWm6ce+MvzFVLZtlHe8sBI25DG
	 fFDU59VQUaOvt+Id+dxZuDlNcsgpmOI3Va6jDH/6cNpUPXkRaN/j4SzjuhaR2vDEGG
	 D5Cnf5Fbe8tjvSpIFSIxmQqKW7qFBWmtQcaoeaj9KNrRRmLqs1nqttavXdEWGRnl3N
	 uoYQ5Wq2vWiYspvjfTfuH9ZU7XPv23Y2IXfs4YoA4KePw971nMJsWNLn7Ls0EsGNPY
	 7HSVJPzqt1APMXJ/+qBqHFm6NOXBa0UHd1wpMCUU0yj8Yl+1ez8ml0q+ttNvso7za9
	 8QMkGxPpfxpmQ==
Message-ID: <sashiko-outbox-294380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ntfs: lock named streams and base inodes in rename
 order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270101000638.4851-1-linkinjeon@kernel.org>
References: <20270101000638.4851-1-linkinjeon@kernel.org>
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
Date: Fri, 01 Jan 2027 00:27:48 +0000

> With streams_interface=3Dwindows, stream ftruncate() and ioctl writes
> can take the stream i_rwsem before the base i_rwsem. vfs_rename()
> can take them in reverse order and deadlock.
>=20
> Take both inode locks in VFS rename order. If VFS holds the stream
> lock and the base inode comes first, try the base lock and reacquire
> both in order on contention. Validate or claim the stream after
> reacquiring the locks.
>=20
> Check write limits and fallocate ranges before removing privileges.
> Repeat the checks if EOF or the allocated size changed while the
> stream lock was dropped. Recheck set-ID bits on the locked base and
> release its i_rwsem before stream I/O or truncation.
>=20
> Serialize base timestamp updates, including rmdir(), under mrec_lock.
> Hide directory set-ID bits on streams and keep them on the base
> during stream chmod(). Limit posix_acl_chmod() to mode changes.
>=20
> Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
> Reported-by: Wahid Khan <wahidzk0091@gmail.com>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> Tested-by: Baolin Liu <liubaolin@kylinos.cn>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101000638.4851=
-1-linkinjeon@kernel.org?part=3D1
