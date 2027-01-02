Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889658;
	b=B50VJEyinWo8ynqj45LroWlyLrnF6Ig3i6Fi7Z/wk5H4VLy0d+O4zM1/x7/3XmSnxWN4
	 g3iFfDkxww5dIVCfNkope/oP7MzaxhjE5GuujGsyX0xBD+CoWlvmGyZt46c/hjtjHax47
	 pWKO20Je3rzGG1sJuw71vI52E3JyAEwB5g4yfVBKBhHGKSXrbzuW65EKs9FprxrPnNmkH
	 dsGKEMzSGMyJZ3CyMVri8aV+HHiFC7UzmqyQ1Efpkp75NFyd0eruRHc45+g0ORxHhBTtG
	 F4aCAo1CfBAbW+zA9ODHVMfWhITGmLJmaAUZXsvvigfjPqQgnJxkM+JBU8vQz3+nUZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+i3pbfqPsYZw7ByqtjwsT0NTU8uopZHBgD72A8Cm8fo=;
	b=dBhhd2RWyadiqRIOVILUtvY7nUHeLxCFVbAo9lsCM7DLbhV4uGDy7nEOokkccsvW2v+v
	 Cq3e7wqcYhfrDK/vJN3K6Y1MwF2mRjDUN9kdWyHnx7zCVb5D1vDZODOUPWU+LWofZPswD
	 3xRczpJYCSNZETto81+3t7ePGrQ4xPMv4ElwoO3Gi4iBhq0ZeJCpZwpO8/1MNsy4Yqlsr
	 gE5GL3MiKP6mmrzy+V9DdSv5Ob9QfFD1D1HMLp2S4PR8p7uLnwgBir937dR3WHPlVjnFh
	 zsNuU5bteMlWF0zM86YobdlHUQgf4iJ0NwGsFF7ZCqCG4ILso46NBzXGN9JBw2qDZjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr6XSoYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBE0606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gr6XSoYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2C001F000C4;
	Sat,  2 Jan 2027 11:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889657;
	bh=+i3pbfqPsYZw7ByqtjwsT0NTU8uopZHBgD72A8Cm8fo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gr6XSoYTVNq/cVLOg6DTiJ8bxB5KGvsVaU1RAiOJCpk7PCSeE3LwXMBio+uCd5/tU
	 MhxTeA+ad/GKg1UxSpIQHw2zZ284MALeLoRC6bpJu360dAir6+3b2CJezZ3JZTUL9K
	 SuqrxWcJUtEn9nlEIGhU2uymuQKM/k/jqMJA8BTl7pa0xZi3QU9gEigUfxVPE9zF3+
	 Y64QueMIouy4+lO2ZGz/sMhordWIE6eFK0RaYp6CmvxUf5E65F28JCu/oSgs/kG7Uv
	 HqHMhB7utrpLWDV7PaeMDz0nKYihskbl128nI0iDvYQ5dZKRQaGBU4BPGhRXwAf4zf
	 rLMQPGpVGcHrQ==
Message-ID: <sashiko-outbox-295351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: allow negating boolean mount options
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102112611.3930400-1-baolin.liu@linux.dev>
References: <20261224151715.665766-1-baolin.liu@linux.dev>
 <20270102112611.3930400-1-baolin.liu@linux.dev>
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
Date: Sat, 02 Jan 2027 11:34:17 +0000

> From: Baolin Liu <liubaolin@kylinos.cn>
>=20
> ntfs_parameters[] declares show_sys_files, showmeta, case_sensitive,
> sys_immutable, hide_dot_files, windows_names, acl and discard with
> fsparam_flag(), so their negated forms are rejected as unknown options
> although ntfs_parse_param() already handles them.  Switch to
> fsparam_flag_no(), and accept noacl without CONFIG_NTFS_FS_POSIX_ACL
> as well, dropping the SB_POSIXACL flag that mount(2) may have passed
> down.  This is the "mount -o noacl" failure seen with xfstests
> generic/696.
>=20
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102112611.3930=
400-1-baolin.liu@linux.dev?part=3D1
