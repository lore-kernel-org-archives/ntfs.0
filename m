Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029932;
	b=Fp9MSkDQU93yI8k+BVefg1CEw7rFJiYEhWk6AIaem7yZEJlXRiLyKIo+X0wEZK5mIX98
	 0FBmPU0g9m59pGYqnrlwYjrZ+IWk+JJFc87pnDjHblnVyN5bgtbSi8UM7PeeI3lEgEP9H
	 /VxaUpKntI0pCwCYynVNki203ZtWD2lGnujh3EiBUgdDIHNKttucfRB4WYXdeLNZfWGY1
	 087dnbQLO7fAhOKfNjyBBast0/tsp+OxQrmY7aLbvtS5mGRREj0LOTCul/0zUhaiE/6Xz
	 LqoldqP2p5Fl+9fXkN42vT9lH2Jc6A+o1MpWKd83YWYaLtPVDWUHb9FMOvJ+zhpAjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/R9rCnx+VSGQEt1w6WOxNMSwBpY3VtvBMNuRdQo8J4k=;
	b=sotqLa2kGmebQHQ2mQPo7oZ+Juk8slkwXIEuMBqWzJu14MZ6m9lQzGot9j6C15rak+NU
	 hA4JF5T3KtVOMS3RcQNOZMIbsb1nfrTfFwdDXHxXf1wZ+kGMsYlzgMLTsp4fn2Ebpqixj
	 Z5oLth24I5Hb7h8N/BYeck1Wy0VL9iob3sLpTdpwdmPpzqRgrtkSyAGwkCDnZfTkdtEvq
	 qpqZRx67tKukTp80nLBasj+d5pXozMo3js6qQ6BtgdjhCZDOozYOSlJgHONBXUIiGxfnI
	 UnO9no4Hg4LoDB2JocNzGt7rheCUGmbe7oNcziS4t7nDJ/ekwz4QUA7TtcsG0Jf3tbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C395hxTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F57B606A325
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C395hxTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2CE1F01562;
	Fri, 11 Dec 2026 22:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029931;
	bh=/R9rCnx+VSGQEt1w6WOxNMSwBpY3VtvBMNuRdQo8J4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C395hxTkiMq13qjrVjj6Z7+a7vKkB2dSM3mGUmhtwY3vu8ELbuxG6uhVJ+tSmVOQ0
	 DfDEftt3qVonDiiZ5Po0cG5NcJPfh8mbJWeWb9gDynLeDpTEhWRFQMKtrYxmqZdRn4
	 fjK4h/OlfoqQOTt/D7XFj0/spvyQfjal3mz7077XSs7IVkCiPI0MA3Kj1g+1yXmhQB
	 asqvNAjHM52a/96y38dh4LTUDdjyhXCEJT1n/trDxgZiOo6hzYrxbR6oGQaIFiQdnW
	 kmFisZftZ2l4G2nzdzFADmoJvs9oQwDu7NaAXSIqj2oojM7S/3Ap6QUI2MLej02//o
	 y5adJYlRUF8hQ==
Message-ID: <sashiko-outbox-264711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] ntfs: compressed write fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me>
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
Date: Fri, 11 Dec 2026 22:58:51 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 2-4 and 6: no issues found.
- Patch 1 ("ntfs: allocate and write a compression block run by run"): 3
  potential issues (2 Medium, 1 Low)
- Patch 5 ("ntfs: keep the old compression block until the new o..."): 1
  potential issue (1 Critical)

Detailed reviews have been sent as separate replies to patches 1 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-co=
mpress-fix-v3-0-bb0a356aa6e2@proton.me
