Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709109;
	b=n6r4/ChQkaMMjRZizOFCwqLvuR+eAOFlQ/RMRWu9hRV7nu8ZNzve0fva3HIf9XmS3U16
	 bySrs+X/kYVxv/vVj9notArhth+uhyUSHjOICZbZIn1s0APfUDDc2gcwV8rCDE+kJsSsK
	 DH66RoFRoZBurDseMPim9S1aQMX0V+5v2wfTHiU2nYGXpN3/HYfI9BHjghOijlBb1DqgY
	 3L9o6j8OyJHfTv+ArQozgoQqCdVHebQEo5YIwGWNlGtBaF93rwnzKJj3GD9QE0TQAP+hU
	 z5RO1KbpUky+E5GzLIG19S8d5reBYDuni/MfjDxSnPfq+AZ7++suHOxuEhLlLbAoZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709109;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0cJjR8FD7916nL6Unz0v+PiSO2c3XW3rGDrffcOCjts=;
	b=2rT6zPKgVEM78vZGsFFAedUV/4KYXHJX8gvEw0QZ9ZiIjaz3/2sigmO+oL6HSxjvjn4t
	 o4x9JAHQYiBRkhtGsA63XurvzBd4uvaEHK+sF6C7l48G+iIOilIZ4DFHVbm++DiQJ4mQj
	 P/hqMpV9bzcGVcaaY8WxwSpFfuS4AUzQ8B1poiNzzyA0T9OafkaaZFBpfNl50izt3llzn
	 yIcpGkYnchGqTt8AVIT/KOZAGnXbv68eFJDGY/RfPB+tc/v8ZaqPfTdF65Vhf/B4XePU/
	 f0wi9LYHs18bWPy5hf4pBVIU1UdOeDnRm3uu1pR18kP/totrxmDd6zC3HWObICuACPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbBEPKV4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822C0606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 05:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbBEPKV4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131E41F0092B;
	Tue,  8 Dec 2026 05:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709109;
	bh=0cJjR8FD7916nL6Unz0v+PiSO2c3XW3rGDrffcOCjts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kbBEPKV4yit0P88Hsng/ABz7evmYVGUbMQVRr20GFFm6HnJ1Zf2iAOfIac2o8fLx+
	 yt+rK4w8cmGXMB7sfjFfSVgGMA2xPoBQToSaPl4V04xHThQL2YChqgyQUvJ2jEkomD
	 8xQ9sTSnc3iEk8jqEsawsQOew4B+JA7+joZpPO+JWw+UOuaVnpSBO5nDh5hNxY/eV6
	 ftRG/PlAvy3Ik64tprqC3jzNoWydEzV/qJjfGaHd53+TA4YxD+m7hRRvrUrrH4Hi+k
	 Kt3ZLdagp16/cVpoueKxVo6VoJK/nMNv8e6Zz4XAFxbf9Gpfqbim5hXTJjNylIa+1c
	 0nvx+uJS1UwdQ==
Message-ID: <sashiko-outbox-255832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 00/16] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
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
Date: Tue, 08 Dec 2026 05:51:48 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1-4 and 7: no issues found.
- Patch 5 ("ntfs: keep delalloc reservations when a cluster allo..."): 1
  potential issue (1 Low)
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 1
  potential issue (1 Medium)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 4
  potential issues (4 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 10 ("ntfs: zero the rest of a new cluster after a short b..."):
  1 potential issue (1 High)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 12 ("ntfs: do not subtract allocated delalloc clusters twice"):
  1 potential issue (1 Low)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  9 potential issues (5 Critical, 3 Medium, 1 Low)
- Patch 15 ("ntfs: keep the allocation of a named stream on the s..."):
  1 potential issue (1 Low)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  4 potential issues (2 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 5, 6, and
8-16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-ntfs-de=
lalloc-fixes-v6-0-90dd30989711@proton.me
