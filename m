Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891211;
	b=BSDRH9+vvnGrOupV0VQClmNVsdGEGs8Nj1iCRhFneM+U43za0g6tvEx/gel3hqNINUuc
	 WHAoX8dQlSNZLqctkkdNUAV9QLFo4SK67Hu1EruQOtTlqOEnOZQTCMJGP0PVAYb0seiF2
	 CbnTUqabo7qfnxR1+bHiUl/8eFVfCw2IK26IHFPpXqd/DwcHPHkJ+at417cgoGhmX0LEp
	 ErWf6jkQiAnfaXDCwjKcLaSY0bhZkfZ33S/hH1s8lquFOVEJsQxpwWWpjogCjMSCta29/
	 vK5iJx5j1lAZw2C/o7l4WonLbyWOBYO7UZ9XJdojojXOXIe5OkCLnZjA0mL5h89KmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IuNCQbQkWYF8y1abR/I1ML485daDtRd10YQHG1zyG0I=;
	b=ElnE8KBb9v6CxRCBFRXU+obB+IpJwLxdK8OOo+9YMnYJye7Hg1aDGB96++DFSiY5TW4n
	 mkREQtCGdxu0E53FTgawyPz6k7u3dhiP5ZKgkeBsg2sB6C0NtU+uP6mR4uttqzl3K9DN0
	 nuIRD5+XY79BIjO0iCcQPdllRKcluKvrNv11YV4pbMyzdvkHA6VeZbHNfQLFsWf9Zeb3k
	 iGdQPTAFGITK4X8dynm4u7oU+sV/lvJS9rXvz2aDpnpwrEtKV49Dmj1NtZ7HKBf/pB7U8
	 wQS4Ey/suN7EA162L6s9DKjKzzirPpMA70K30FCgSgClt9t2DXC0s2rU6Jh2opbr5ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehrIzo0p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B68606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 12:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehrIzo0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C991F000CA;
	Sat,  2 Jan 2027 12:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891211;
	bh=IuNCQbQkWYF8y1abR/I1ML485daDtRd10YQHG1zyG0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ehrIzo0pvlHSnRZqoo50696J7asOjYuqW+1ELu0cUiaS9ZXQ4tr5DWZNMTRKnq1S6
	 XFr0uVDZ+U/3lppk3hN5QAztVc8SFKEsewhK9bQtkMBoGN8fxK2ocWXb6VlyQBGWCk
	 y2CuPZPP5HFY2L47f23lGMjCwVdvVas1KebS+NHrArmrEjWuGJEjg1K0Q9NJFTatGN
	 xCwH0YUSEJvmWux0Zle0UUGUOUhWA9yUnUMuwh8HJ1BpS7qxnvB172s2kq0B6V3BKp
	 cdwqBvfra5PewOw6aTTHvbSEcU55fT4AaeLOUwwon+z9Ma1Sa/RlVH+rNE5HgtMxZW
	 Qf9kMbV4L/Ybw==
Message-ID: <sashiko-outbox-295387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: do not lose the error of the base mft record
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Varone" <rich.varone271@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102115031.3683119-1-rich.varone271@gmail.com>
References: <20270102115031.3683119-1-rich.varone271@gmail.com>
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
Date: Sat, 02 Jan 2027 12:00:09 +0000

> fsync() of a file that has extent mft records can return success although
> the disk refused the base mft record of the file.
>=20
> __ntfs_write_inode() writes the base record and keeps the error in err.
> The loop that then looks up where the extent records are on disk assigns
> to the same variable, and a lookup that succeeds sets it to 0. The caller
> takes the record as written.
>=20
> Use a separate variable in the loop.
>=20
> In a test the disk refused the base record of a file with 18 extent
> records. fsync() returned success and the old date was still on the disk.
> With this patch fsync() returns the error, as it already did for a file
> without extent records.
>=20
> An AI assistant (Claude) found this by reading the code, and wrote the
> patch, the test and this text.
>=20
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Richard Varone <rich.varone271@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102115031.3683=
119-1-rich.varone271@gmail.com?part=3D1
