Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403799;
	b=1uuxl6+tFzgIpztxLo4aGqFXbLCe3kGQUqgr6b1gutuwgu/mKPhNgUvrSjMSotpNlU85
	 5eTP+I6JSVkiYtSRKohAs+dWt/4Lzm0dgrKvHw+9I7SAtwSLvE6yk7Yjuc1wp2fONdt+d
	 mxoHiNs5fNWUadvHWzACAzH1aEbuYWwKY7J9CZcNiXjKEJ9YxHoeTK7YzSofH5CmoCfF7
	 sQk/k9DKfcthmUXFNldFvLtXZuYg6VZN/Zo5wtsPIfdP1tkSRltj1mUiB5u0E1p7Z6r/a
	 QX3ERO3xc2/wrP2dwnVERyjMi9b6PED10d4+AcWP/hwEjT4refs8SRvmMOvNK3BFdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403799;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=HRpnnKXs19ZzP+0IsoNVxbxuZLLDZs/BVqttse20oKc=;
	b=kATq8tcWTal9rQHOCzIhZ1q8nto3/xRI7AbLhZYtCqNlUD5U4m9S96VUVvY2X2OAh2E6
	 dvJTf5GHXvINQWWo/g2AnksVbK+Pkn+CeYLcSmqA3TZ02mnKkuZtdnQ5zoNyzj5ggQR1/
	 Ym5NGh0QaR8bBVhoNl5RepxXc0obQ8zfgt9UD7VsCvww+pjcunWeETpWgQmgzVbf4lQVr
	 T/IpKmPtRzyLo5jS9pMjc+q1Nmj+wPvn9ud1TvooqD0jq+IkZVZyvoGU8P5cQ7X5tYXA0
	 PpaeBkp9/LOgQHgUswtBf5QkButWL/my2WPDSfpPjIc7pQPc4983KjqFkAn6Pb3whJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZA6X3F1f;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8AF606A31D
	for <ntfs@lists.linux.dev>; Wed, 16 Dec 2026 06:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZA6X3F1f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=HRpnnKXs19ZzP+0IsoNVxbxuZLLDZs/BVqttse20oKc=;
	b=ZA6X3F1fwLepTCn/Kk2JD1iw/DcR17X1yJKO2I4jTqPDpk70VMs6P3nxYgcNhq
	CeLjoe5KsIriseUc8lHq6BfctA7U9PH7cVNqDUHMvnrZCnNxET1/O6+/fBnPaKY2
	UhEtNcDzaFWDNdx3wUaC+SzcNmlV6hS1a7Y/tRMk9bKGk=
Received: from [IPV6:2409:8900:1e87:de41:1d6b:232f:3a97:dae5] (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3bw6CNCJrQO1OQA--.58964S2;
	Wed, 16 Dec 2026 14:49:40 +0800 (CST)
Message-ID: <0e2be6cc-43e0-4c1e-97bd-0810acc35fe5@163.com>
Date: Wed, 16 Dec 2026 14:49:37 +0800
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ntfs: preserve write bits when the read-only attribute is
 unchanged
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261216011243.1293773-1-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261216011243.1293773-1-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3bw6CNCJrQO1OQA--.58964S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFy8tF43Gw1DXw13GFy8Krg_yoW8Ar48pr
	Z7Ka4jkw4Iyr1YkFsF9rWqvF409rn7Gay5J3W5X3s7Aas0qFnrt3s2vay0gr47t34fAr48
	XF1Utw4aqayav3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2-erUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gSRXGsiNIQo8gAA3A



在 2026/12/16 09:12, Hyunchul Lee 写道:
> Changing an unrelated DOS or NTFS file attribute such as the archive
> bit can make a file with mode 0644 writable by everyone. ntfs_setxattr()
> updates all three write bits whenever any file attribute changes.
> 
> Compare FILE_ATTR_READONLY in the old and new flags before replacing
> ni->flags. Update the write bits only when FILE_ATTR_READONLY changes.
> 
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/ea.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index 64c9f81b7c11..1349b988e8d6 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -967,12 +967,14 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
>   		if (err)
>   			goto out;
>   
> -		if (ni->flags != fattr) {
> -			ni->flags = fattr;
> +		if ((ni->flags ^ fattr) & FILE_ATTR_READONLY) {
>   			if (fattr & FILE_ATTR_READONLY)
>   				inode->i_mode &= ~0222;
>   			else
>   				inode->i_mode |= 0222;
> +		}
> +		if (ni->flags != fattr) {
> +			ni->flags = fattr;
>   			NInoSetFileNameDirty(ni);
>   			mark_inode_dirty(inode);
>   		}

Looks good to me, thanks.
Tested on edf49e2d1190 with and without the patch:
toggling the archive bit through system.ntfs_attrib, system.dos_attrib
and system.ntfs_attrib_be leaves 0644, 0640, 0600, a 0755 directory and
a file under fmask=0222 unchanged;
without the patch they come back as 0666, 0662, 0622, 0777 and 0777, and
an unprivileged user could do it to a root-owned file and write to it.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

