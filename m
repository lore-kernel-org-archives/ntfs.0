Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732077;
	b=h21vrSND4uQfJTbDnHJCQhHEJmneaO7i3uCtfdAAibbVh0qZhoh7Ix9B4P7JOkTswI7z
	 /w1nvLx46x3JEZluiJDbatPaFvMzqtpKHcUgOoIExF5My2YKlM6JCv4AhPfs0p0+FZ8r9
	 npF270FFnor1bmbuntW+0pLrCKPxuGGgiY3KlpKXVaAeOuwuzwEJBRSYvlUVpSlKj59Qz
	 K3oO0G17GLpU7qYy58HtZifhiylezKDBE7ETSOI18ymADUeCxo/D4YhfKEkG1OuAA1ePM
	 Z7hePUk8sw7iYWKK3IXciOg4w3AwD8dif3yk+buBVSNjTUK4EWyJQotJV6xinVPYhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xktnW0iqYDz+JhaOZCO4KNZk3kKPikWzQMIjs5WygAo=;
	b=5qOG7igw8LhmSZ9Lokz2uA2gc8s2H35DkOwvWr/3oCcEzshC/FnlTtA9Rk0pYBjBxB1j
	 zp9/4VKkmsNYBvkAy79s+k9PI8UoSiVXJoR6EQM6jmMrN+SaaK1dyduN66MJ5pL5NxiT4
	 VMmmYftWfVkO1NeHnloILD6uQXOzO6q2szQZUXx8Jh8qUmPbKdu2blgngnuwgu5Vh+SPi
	 g3sM5ts6psrsjfchgDTuXAvT8Cd0VqUW5V4dwzYiqbq148VNAAU0WHpUUDanTfjebX+aY
	 FN9x0tuGd+14uPiA2FnXX5bmegAXyt4QZl3qTIBa4S95c9lYqPdc575EepDxoUFlQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIZkse4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63FA606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 12:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIZkse4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3816A1F0092B;
	Tue,  8 Dec 2026 12:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732077;
	bh=xktnW0iqYDz+JhaOZCO4KNZk3kKPikWzQMIjs5WygAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hIZkse4sIVVvseoxPyYUGHoxUcc7erNhN2DV5DsEL18GC2U/RlsjVMtfZmaonVaw/
	 mFys2J1hgnuWzQm9xbl6vvLofNsVQ9ucUWqT8ilfsfgLRxoS8RXfrxGVx9v7506bJ9
	 g1ZrFPl9kxVnXdzWa/i9tT0uuk0wjCIQDVS7mSRrOOLSysFR5Aopon0Ac6vGGgFpwG
	 dYiLzsRGnZP6rQP73otQ42zvfv+WZjHSo2Y9VH7HpiCrSXJSxWRChgr92IHvlZNDHD
	 AxWroDoNAYz4uEnhl+F1fLzEyTNesIEvHFLQokOZxe/reS5xWoZ8Bg6SFyHYVkLocE
	 oNx7KYLUlLgVw==
Message-ID: <sashiko-outbox-256427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: write new sizes before freeing clusters when
 shrinking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
References: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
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
Date: Tue, 08 Dec 2026 12:14:36 +0000

> From: Ernest Borowski <ernest.borowski.git@proton.me>
>=20
> ntfs_non_resident_attr_shrink() first frees the clusters past the new
> size and writes the smaller allocated size to the attribute record.
> After that, it allocates a new search context and looks up the attribute
> record to write the data and initialized sizes. If that allocation or
> lookup fails, the record is left with the old data size larger than the
> new allocated size. After a remount, the inode is rejected as corrupt
> with -EIO, and ntfsck reports the corruption. A truncate reaches this
> path through ntfs_setattr_size(), and a failed buffered write through
> ntfs_write_rollback().
>=20
> Write the new data and initialized sizes to the attribute record before
> freeing the clusters, and only lower them. The rollback of a failed write
> can pass a size larger than the data size to keep the clusters allocated
> before the write, so these sizes must not be raised. If freeing the
> clusters fails afterwards, the attribute is left with more clusters than
> its data size needs, which is valid.
>=20
> Truncate the page cache past the new size after updating the sizes in
> the attribute record and before freeing the clusters. Because a shrink
> can now fail after the data size is updated, make ntfs_setattr_size()
> and ntfs_attr_truncate_i_locked() set the inode size on error to the
> data size in the record, as ntfs_write_rollback() already does. If
> looking up the attribute again before making it resident fails, log the
> error and leave the attribute non-resident.
>=20
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-ntfs-shrin=
k-size-order-v2-1-ab7afffc5b10@proton.me?part=3D1
