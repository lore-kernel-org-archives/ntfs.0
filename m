Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586285;
	b=HMqODKxQFPXGqYpHBg/8p5iUN+o0D/5eLR0mfkQ58BW2J7ZyjdSsCyK0F59fSQjaiF/Z
	 OALlhi0cL1vAWUFsHXr/ozmQjmdGYNv/RH3D0lOLC7WoveoV8GGlxl8TDIYK5uDpiU2UQ
	 1lloRtvtU7rjRfVn+lPQ3HgsLKkT2t4vNGCG8bdtmlNUfWj4HRiPFRxy5h4lxjwUZs5DW
	 KtyOp0sBR3zCgynkhakljFWUrN2GLlnP5dMMe7L6ukcpHJ0VrFxA3af/KezZAqjR+qugv
	 I21Rhp7wdwnPPJnHnmcUr/f+SOhlvu7FgBmbHbOxOyC5ezgByMs2TyluJPNFFJgrL2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586285;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=2wJWGZ6Up+egbF611kCIrWhDsOefGgSo+lzWy1HutqI=;
	b=kTIx5Nalnnw8ajMKTsqMoudERb9VSEEJhzDdlFnAi+awatuR3gmuyUKqgWHhGSXH8uJs
	 ngHZFw5z7dPD4wC3URY298NLOe1/8jbKGU9o5rCkrRi5vWkVaqko9LqEwfLig2fWTDt/s
	 +aQa9x0+iwBKysDcAzKKwSKlv4WSfmuK0UyaJ99jTyBpAJLc5z/GMVNi2JKZPvXhsZuzE
	 5ODuaZFFGnVRGzR5NtduhRnaDFKCElofkodoJSvJMf+ug8c93MPNlCTcKFIUsWQx6hzBC
	 lGWOvfBazjr30ygHTeitrt48S/uk5IwIt9Bs2eJx6LEA0TzHOgywQ62I2dW6at3JPJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LQ8rMVx2;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388C3606A337
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 09:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388C3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LQ8rMVx2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=2wJWGZ6Up+egbF611kCIrWhDsOefGgSo+lzWy1HutqI=;
	b=LQ8rMVx2j7YV4g2mEivTroN98Ykm7OheMkxa3L/EOm2C4Z9+bdoFBnlUI/A8YB
	84UOP9AhmZx/Sbh6rah7oTr7IaGBDj2iDb2+Dltc/2KOlYg56MkiyTTl3TRhlr+R
	cyql3yR+h5fxnB2yFU8v51u3XI2Ss4F9sJVzOcSUmngUk=
Received: from [IPV6:2409:8951:5e1a:701:3fcf:3aae:9640:4cbe] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3f5VP_SRrCvydPw--.48953S2;
	Fri, 18 Dec 2026 17:30:56 +0800 (CST)
Message-ID: <107a7c54-ef47-4409-9465-7a9b6245aec5@163.com>
Date: Fri, 18 Dec 2026 17:30:55 +0800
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
Subject: Re: [PATCH] ntfs: use ERR_CAST() in ntfs_attr_readall()
To: Namjae Jeon <linkinjeon@kernel.org>, hyc.lee@gmail.com
Cc: liubaolin@kylinos.cn, ntfs@lists.linux.dev,
 kernel test robot <lkp@intel.com>
References: <20261218080911.91536-1-linkinjeon@kernel.org>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261218080911.91536-1-linkinjeon@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3f5VP_SRrCvydPw--.48953S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GrWUCrWUZryDAr15ur4rZrb_yoWkZrg_u3
	WIvF1vgFWDtF9Fka1DZr1ayrZ8Gw1xKF93WrW3KF4aka1Dtw43ZF90gws8AFWDXrnYgFnI
	kF90qFnF9Fy3ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xREPl1tUUUUU==
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hB3Qmsk-VAs+AAA35



在 2026/12/18 16:09, Namjae Jeon 写道:
> When ntfs_attr_iget() fails, bmp_vi already holds an error pointer.
> Use ERR_CAST() to propagate it directly without converting it to an
> error code and back, as suggested by Coccinelle's err_cast.cocci.
> 
> Fixes: 56cc42a7b387 ("ntfs: return errors from ntfs_attr_readall")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261218085258.jNEbDpik-lkp@intel.com/
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> ---
>   fs/ntfs/attrib.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index ced5665ccc0f..6ab27cc1dc78 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5843,7 +5843,7 @@ void *ntfs_attr_readall(struct ntfs_inode *ni, const __le32 type,
>   
>   	bmp_vi = ntfs_attr_iget(VFS_I(ni), type, name, name_len);
>   	if (IS_ERR(bmp_vi)) {
> -		ret = ERR_PTR(PTR_ERR(bmp_vi));
> +		ret = ERR_CAST(bmp_vi);
>   		ntfs_debug("ntfs_attr_iget failed");
>   		goto err_exit;
>   	}

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

