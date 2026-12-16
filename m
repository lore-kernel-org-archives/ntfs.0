Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384172;
	b=EnaS9N4LMvsqm1DL/5sg7OCLsrhIjCsxK0DjH82kXHb/1dq3+TFY6BH/X76PIEcAo9t/
	 IkxOU8Wxd94XsfHKXZbxIi8wcaZEN2hxNowu1XX9ymu+RK+lgBoZSBo+fBxqwtjk+nNTR
	 NM1F76dxl49JdJGrgDqPhirKf9W7AV7Tiv/dThTR+yxIHr0vzpKzWGi8w1K6aWOvqYNqO
	 T6FmRWTlR5xrDIyxC3q7YTkncdoIfkqaewZyzF/hmkw/EVzH93tbIRbMhE9srdx+W3osM
	 xFfHXvQUA0QQiyNg4ufwgja2dpsxMFWBAlX/U1XYUpLZKFqWxofiCtupXvscY2YSCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PGmh6AlriEt6sjz3ssr4x/wts46KiWaN3GFTV4vMfqU=;
	b=IK1YTEJI7aCPGhUJqkWEjbQCOewltXSe5DyJWnlYwMTIK3ZtUXZ8C1BsJr0ixxwbtxLY
	 1PM8NiT7BXx0f58LdcyCmXwCSVdryJpdnwGGWLtzaelYJTN5UHdlAGCyNZWWxhrZ8uXAw
	 kqztl+LccRfboLKkceeZUmhJvz60IUnSRXYQwW4oV2UzAhCEwX6l1K0UXuixdnHWX6R+C
	 uFTCMLrxE71yf9PfYUXZMM6KGgOpGJZEFw7Y3iKJajcHxA+tvfFvJ3kBlJDi7qoh80O+s
	 oVCOXZ3SWGVx3OV0sfSJxtqlftPWTVqlLlpkhVr1tCFNlOMN9/If2K/RPxFB574u8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Tr8ojc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E7F606A31D
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 01:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3Tr8ojc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2A31F00936;
	Wed, 16 Dec 2026 01:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384172;
	bh=PGmh6AlriEt6sjz3ssr4x/wts46KiWaN3GFTV4vMfqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P3Tr8ojcyR3UCOIAIdSfqNlVCgmM8uhL+Ibmaq9jplrTxGTPK/J1kKgN/5MQTbtl6
	 UM5Tkvh15p71KVwAInl9psaY0DHDRpeichHe00LaAPgwtVQCnfC3iFwQYnXHelj1yT
	 XXqPlSYQeGtWk7JgQ/dJheOWMN3HUmjYYKKmEb/eO9YqcvPJIo3i21p7f0zsuKFcHX
	 U+qc5ZsKRTfDqH4UQ8VDJ0bhgKOHtqJYPTCEHhKL6Fb1gKf66KVIaOiBva0PIfBW/+
	 pGnbcfVx2SipOpOYIDNdVwGzy5sHxucmSLvQhNZnuQpAWzxFZLiczDR8d29uR3RBda
	 PInlGGX7Lox5Q==
Message-ID: <sashiko-outbox-271769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: preserve write bits when the read-only attribute
 is unchanged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyunchul Lee" <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261216011243.1293773-1-hyc.lee@gmail.com>
References: <20261216011243.1293773-1-hyc.lee@gmail.com>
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
Date: Wed, 16 Dec 2026 01:22:51 +0000

> Changing an unrelated DOS or NTFS file attribute such as the archive
> bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
> updates all three write bits whenever any file attribute changes.
>=20
> Compare FILE_ATTR_READONLY in the old and new flags before replacing
> ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.
>=20
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216011243.1293=
773-1-hyc.lee@gmail.com?part=3D1
