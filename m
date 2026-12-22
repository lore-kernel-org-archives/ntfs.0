Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958960;
	b=dUUzrg2lHoyBGajC57hzFBhaWE3vBYN9X8wXe1WSiXPaUYmczmSl71rX/G6QCF+Ylkte
	 8sd9U9DeiJ8tvgrisBkYDc84z7/ep3A9epTGSZ8az4lLN0/H8xzwa6Or8YB0rUVW7780H
	 DJmomqzII37peP3S9w7xBywMSaKp8NsW/JRp67/tb0AZ8SE1K08tmuZP7ucljewJ77klk
	 JLi+o42fXymJ8r7RHjC0J1ouXpwedcg+qMwvss94A08D/bEBlTPQNlP9nm2EBUeFF7CAq
	 cYZN4bUCt6/4alfsPpsW5lAQQHKhfybOzlIKnKPPuXl6eF9HgvPp2W7jPrITyX6AuMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a6+6NrnAKe3gnGJHVBvj9u+CI1kZO0H7Sg+x57L9R38=;
	b=P91idSn2ZT8gn3CuAsMfETOQvrrTuzwDYfjlEEpC+Cf0wqnwFqxt/nlp/t+Y63Micl6D
	 4Xa2QCSdwFpaheY/RTzkGXRI+ifQTMdeti0cdyN0h87hviU5Zep0N+qVbDlp/H/v4OxTt
	 YAChltkovCSyJpSuH/B7SFqoaWNV4DONICeIR5yoPVepFrXrIngBye1SvlShhIeWXJIVK
	 kKWTAMgKIc+uMV+YEZKTvafsE1c+Q9OFPUZr3F61Y6Qvz25WERm4NeRzRtdw8r4mf59je
	 lnFbeCAcyzVGRVMYhe9gJzirGRlj7WOuQ8VdKGLGAZERfxP5Yalr7f1NQwGCka90n3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGrSRkhq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42313606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 17:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGrSRkhq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70451F000D9;
	Tue, 22 Dec 2026 17:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958959;
	bh=a6+6NrnAKe3gnGJHVBvj9u+CI1kZO0H7Sg+x57L9R38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NGrSRkhq2CyNiJhNSz2Dv4pvov0Dp8qFYkXt5gQDnpNrAAjotbFsyLdrRhO0Jt2bz
	 Cd5r7KbtuDkpUc9B8qblDnEXSTuedFooss7Hk4+MZTHkqM22JOJDgjYJaN/mNNv9IS
	 VJb+umpxevoIA3pSruk/o4Y7K6zELJwTOilk/fhgrbiKIIfwxnmV4cSXmDUYOJCdaE
	 cknvarLbi1P5hrY0m/P1A8fOtEx+Zz2bFCJTqLLCPdI/GI7m7jU6wmkFeUOwZ5g3Jz
	 ifxePiuWYguz5WQuPPq6A8ecw1QB5gYOAiciRRu5PgpC9ECmfk0pXvIX5KqdBLhVnq
	 LnysGZ7CUn0UA==
Message-ID: <sashiko-outbox-284664@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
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
Date: Tue, 22 Dec 2026 17:02:39 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("ntfs: do not hold mrec_lock while readdir copies nam..."): 1
  potential issue (1 Medium)
- Patch 9 ("ntfs: stop readdir in an index that is not a tree"): 4
  potential issues (1 High, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 5 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ntfs-metad=
ata-folio-nofs-v7-0-7b0302ea8641@proton.me
