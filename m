Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498949;
	b=4ig6kpBxatgM4C1mshu8J4XCNBZAhPRPXcLh01Z/ES9soqf2/HVz7MBg9HmIamKDVnIB
	 LLtrkeN/9Im8p0N6vUu81flAlXYjrmgoEsA2VJEqcTQ2+1AsaJEIuw6v8MC8Lf28mYDxp
	 1FfnZLmZgJi7P0gvyyfwKBS/Na5/SHyOz6SK8JMJ9RJGn+ode1hUYDpM770iJ41ICU+A+
	 u1Bs8jS9ZDNPDtatG5B/e+rstKDXZAcOmABcstZ+d86IGD1Q+EWa7brRgsXflouYZmrBB
	 gLieUEP2Dn2nGVLINLtdpnJcvm8jK4L05KkPohvRNj++BlOfERFf7jhuxTRLCKkDTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kjcF1jVDigMyrq6xPZ1m76I1YstrSdHR3WYl/f04QaY=;
	b=P1JKEDxCTYJsvP4wxBQsQpub/8TuY46kYzXoTQnnS+qei5irrLaTSDzNPmVgDIXqI+ut
	 E+xRw76T7PBAyvc2i+aA3sPZPUfEzDsf/X4X8fUYncTxvclw08ZEpZkJcWJ7igBrlYbqh
	 8CscfUeDuDfTX3xjNRw7IFqVwhs55AF/kPgxV9i1Aj1tZxOa5Fr9EErOGlaDR6WqfZ9oD
	 TQEmg8n6oRo2XfGJgGobxRAlVvay8qfQDAGsFUtDWzFk0hKKJf2et4vK+urB/Dk0ckqgv
	 Tm67Z3Tj3bnjZ6VfujlpSg+GVY9BjbtZjfhT+/Ayewf1bJHTuGdGWoWoirKQ5CpCkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YN1V2yMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17061606A329
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 09:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YN1V2yMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D254F1F00936;
	Thu, 17 Dec 2026 09:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498948;
	bh=kjcF1jVDigMyrq6xPZ1m76I1YstrSdHR3WYl/f04QaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YN1V2yMKqdFnIa6QAyqckE9/6d8Ef8yIdYzfwAdwAXjt+PAEV31ZgQGn7zGz5bhiZ
	 8cNscYoEWb/UosdaEsHlFomtCeoqgukE4XXKUiYZT0iRao4tfMq+sULCW1kg/Wz36B
	 7xP/imilC/NtX4rEWtrzOfUv5DpxeQUdx95ky8nFc7wTCW7TbLsfWozDx3jo2gMfhq
	 TEVX19HkrJZNZLGwma3yxCttdpgi5K2c/U5ni1bZO3z851yIPvYTVVNMYiLzqB9rIG
	 UPzallzy52rdm4hlnm9WqGCd0jpKOqJ9ezDrlIAUo3ZM1baYj+Iw3xdTQPJzNIOdLq
	 I4KoUK/KcgzRQ==
Message-ID: <sashiko-outbox-274876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/7] ntfs: synchronize the in-memory size handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217085822.1713956-1-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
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
Date: Thu, 17 Dec 2026 09:15:48 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 6 and 7: no issues found.
- Patch 1 ("ntfs: mark the base record dirty on a resident write"): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("ntfs: roll back the size update when the attribute l..."): 1
  potential issue (1 Medium)
- Patch 3 ("ntfs: read initialized_size under size_lock in the i..."): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 4 ("ntfs: update the in-memory sizes under the size lock"): 1
  potential issue (1 Low)
- Patch 5 ("ntfs: serialize the mmap write fault initialized siz..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085822.1713=
956-1-zenghongling@kylinos.cn
