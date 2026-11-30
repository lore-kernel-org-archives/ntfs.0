Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010616;
	b=dzrX+bgC0NP+NreZ1Eb4+WuInGtR+rELckiSOPRyUed3zX62Abaj0pCcWp0n7BBN2TCn
	 CbkGJjqrkfvPHoUFxQVv7vYIekIt4LsXVTNtVMarX5hGtRtCQAXrL9UQo9kV8ruP/h23g
	 04ATAHFCeUPZX130EH3S2kc7oZkNLZ+60a0Un7NGqYtEMc2rb85C70EX4YGug4oQuZC7S
	 xRwAGzTBDxkxoCXum1JfI3KIKTAHkSmDoKciTw8T2ROsWIiBnUjhJix8ZYpYs2RlO+/uB
	 L6jnjEZn5amYPSB/LS+dNLk3L/rAs8YIHOeFC3fjmfPbkv1E4q1LVN0Hmx1aOQRqIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010616;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=l+n+ndjelkRSQVw3vRkTKykIee8NZ+PU4K3HPysa7yI=;
	b=1iDatoKpAjmA+JyOSm5uFdYJk1YahodzjiucmKgl7pzDZwrE0gGI7hLjdxwaKjNb9eUL
	 gkfOu82IB9QMfzcLdwKI/58zHUHNfHsokp41EUdX8ShXkmZIQOxqkGBbZ7FECUI/qOScC
	 2uydw8L4uD1nt0zrx1wX0PfjJmZ+nxbSUL6zr4+Ez1J9I+eJBQEa2o5eFNyQlkc5zgZGM
	 6glez40B6kv0Ckvjg7Ni+sZQLHG3Wcd1ex3VN59+eC5YgQ7rrKTrN4M27PdWvkQBXATBc
	 uleRHdh3K7rD1uRRba8YwEBz8X1nxlY0p2Tu7ELBVxAs7sGzcdRPDAGnzFWG6zjyRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mmS/foWb";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A1C606A33E
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 03:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A1C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mmS/foWb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=l+n+ndjelkRSQVw3vRkTKykIee8NZ+PU4K3HPysa7yI=;
	b=mmS/foWbIDBiVnKXeL84hBqU+auAVHEtg8csO2KpAb5tVhZYXO2HPAVVXJx9N7
	fv32Qur1dPn9/Z0Yn8vJZzaAFqkSgVrd5QOwCwgjQ78S0g13yb3mERAZRZPoy0qa
	j88i1BsTr8UZWBv24LQiLQXqnV03Zvc95itKF1z4ZsKX0=
Received: from [IPV6:2409:8900:6ae:3295:bdf5:7149:7d26:d2ca] (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wCnj6Rq8gxrqunVKw--.17147S2;
	Mon, 30 Nov 2026 11:50:02 +0800 (CST)
Message-ID: <88cb4d00-243d-4c6a-be99-e7153cee6d6f@163.com>
Date: Mon, 30 Nov 2026 11:50:02 +0800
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
Subject: Re: [PATCH v3 6/6] ntfs: read initialized_size under size_lock in the
 mmap prepare path
To: Hongling Zeng <zenghongling@kylinos.cn>, linkinjeon@kernel.org,
 hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
 <20261130030708.59798-7-zenghongling@kylinos.cn>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261130030708.59798-7-zenghongling@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wCnj6Rq8gxrqunVKw--.17147S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KryfZFW8uFWfZw1kXr1UZFb_yoW8CF4kpr
	Zxu3W5C3ykZryjkwn3Kw45XFWFgw1xGw4UWw1a9w47ZrZ5GFnYgF1YyrWrWa18trsaya10
	vF1DAw1xu3WDAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jrGYLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6gu0f2sM8mv38AAA3T



在 2026/11/30 11:07, Hongling Zeng 写道:
> ntfs_file_mmap_prepare() reads ni->initialized_size without the
> size lock when deciding whether a shared writable mapping needs
> its initialized size extended before the faults start. The field
> is published under size_lock, so the read is a data race on the
> protocol the other readers follow: a stale low value causes a
> redundant call that __ntfs_extend_initialized_size() re-checks
> under the lock, and a stale high value skips the extension and
> leaves it to the write faults.
> 
> Take the snapshot under size_lock like the other readers.
> 
> Fixes: 9c87959601e8 ("ntfs: update file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/file.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 956aad92cc72..d6b2fd186b92 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1048,14 +1048,20 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
>   
>   	if (vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT)) {
>   		struct inode *inode = file_inode(file);
> +		struct ntfs_inode *ni = NTFS_I(inode);
>   		loff_t from, to;
> +		loff_t initialized_size;
> +		unsigned long flags;
>   		int err;
>   
>   		from = ((loff_t)desc->pgoff << PAGE_SHIFT);
>   		to = min_t(loff_t, i_size_read(inode),
>   			   from + desc->end - desc->start);
>   
> -		if (NTFS_I(inode)->initialized_size < to) {
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		initialized_size = ni->initialized_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
> +		if (initialized_size < to) {
>   			err = ntfs_extend_initialized_size(inode, to, to);
>   			if (err)
>   				return err;

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

