Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006032;
	b=Uvcb5rgzfg88BlMty1cL+zR4+nsjJo5wGB9ACIrVpq4zAKiDT0p7uje53eVXASN6i8IH
	 Ml4pEJe+L+RWr4xVMZiGW8zgY08WAanUzSVumyDxBnB7OKKKoRj2+FgaPtsXd9KMHhtFg
	 2FHK6ubNC6+TzmpOW4aDkrkdUXAONtQ1MHiDzuh+Sk0QlLjPqrzdsh6DTipP3JHo4TpFF
	 l5Gv99kRztkFJDGWgXLSbw8pfNLA+m4Uzco0KPb8LXs+Cs44P1o2WKSd5Vpt613BKZhvw
	 GlsGSB0jws/Vu9dfM4VMDfORjFPBrg8Y1CJGIUX2PZz8B0VPi+Hf5vV5jPy0KYIFTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006032;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6Nb9w5858Ttse9KFmxZZJJjYANbX9E6iZO8FfGS6REM=;
	b=NQ8SKOr/lgLf5ieRyzybEoDeF1mushpZ31en+DPTY8B/r02Yh7LCuVNfIsTlX0XfBQN0
	 CVwYbslVwXviJXBXtwoIOV8tuLv2COvr5il0sXqZjHUESP/nOKBn6yokp1Dsnu8lBgubM
	 uBBRJY10C7XUoitmbs5JEtC4wGPUOuU0FLuhIhHV4ydRKpXCqwnbS9/Yo1zk9Cx6mpjpw
	 fV7YNviBd5Sb7NeyLIc+dQDf5v4JICIqrqDDC0JP6uB0okzzvlR4rNfc+ArIG4gxdLMCL
	 we91BVirqCvWaHcvwT6+AdUaXCis2II2/iK8QMcTe8DBQ0Pn5C10Ytg4BXip6Mq4wsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fxdl+Euz;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA4B606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 06:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fxdl+Euz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=6Nb9w5858Ttse9KFmxZZJJjYANbX9E6iZO8FfGS6REM=;
	b=fxdl+Euzd6HUOd+QMqttE1BHW+kdqow6hVmKl1TpccrQysafz95HuGRc5/N0Ev
	UbonawT2dM/jxp8IPdMHHhqjczLmxt7CLIITf9lNjCqXjoLB0YLc45tLJJ3JBpK+
	gjk1vSvVeUgvrLB3hgdGiBbiaYNso3TqMbCVlbuzotkWY=
Message-ID: <207bf70d-0e25-4cf2-a2ec-9f6d652f23b3@163.com>
Date: Wed, 23 Dec 2026 14:06:53 +0800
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
Subject: Re: [PATCH v4 12/16] ntfs: trace volume synchronization, shutdown and
 errors
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
 Dandan Wu <wudandan@kylinos.cn>, Baolin Liu <liubaolin@kylinos.cn>
References: <20261221095207.2997647-1-dand_wu@163.com>
 <20261221095207.2997647-13-dand_wu@163.com> <ayoFVmXLeQTHhbU9@hyunchul-PC01>
Content-Language: en-US
From: =?UTF-8?B?5ZC05Li55Li5?= <dand_wu@163.com>
In-Reply-To: <ayoFVmXLeQTHhbU9@hyunchul-PC01>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3H5T9ZCtrpHY3RA--.22855S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyrCFyUtF1UArW7ZF47urg_yoW8ZrWDpF
	Z3KFy2kr4rAr47Xasrtr48Zr1Ivr1agr4UCryrK3ZavasIqr17WFn7KFyY9FW0yr97Cr1f
	JF4UCrZ8Z3yj9FUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRV6wNUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QH+lmsrZQG5gwAA3e



在 2026/12/22 13:06, Hyunchul Lee 写道:
> Hi Dandan,
> 
>   static struct workqueue_struct *ntfs_wq;
> @@ -491,14 +492,16 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
>   	flags &= ~(le16_to_cpu(clear_bits) & le16_to_cpu(VOLUME_FLAGS_MASK));
>   	if (dirty_if_errors && NVolErrors(vol))
>   		flags |= le16_to_cpu(VOLUME_IS_DIRTY);
>   	ntfs_debug("Entering, old flags = 0x%x, new flags = 0x%x.",
>   			le16_to_cpu(vol->vol_flags), flags);
>   
> -	if (le16_to_cpu(vol->vol_flags) == flags)
> -		goto done;
> +	if (le16_to_cpu(vol->vol_flags) == flags) {
> +		mutex_unlock(&ni->mrec_lock);
> +		return 0;
> +	}
>   
>   	ctx = ntfs_attr_get_search_ctx(ni, NULL);
>   	if (IS_ERR(ctx)) {
>   		err = PTR_ERR(ctx);
>   		ctx = NULL;
>   		goto put_unm_err_out;
> @@ -511,21 +514,23 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
>   
>   	vi = (struct volume_information *)((u8 *)ctx->attr +
>   			le16_to_cpu(ctx->attr->data.resident.value_offset));
>   	vol->vol_flags = vi->flags = cpu_to_le16(flags);
>   	mark_mft_record_dirty(ctx->ntfs_ino);
>   	ntfs_attr_put_search_ctx(ctx);
> -done:
>   	mutex_unlock(&ni->mrec_lock);
>   	ntfs_debug("Done.");
> -	return 0;
> +	err = 0;
> +	goto trace_out;
>   put_unm_err_out:
>   	if (ctx)
>   		ntfs_attr_put_search_ctx(ctx);
>   	mutex_unlock(&ni->mrec_lock);
>   	ntfs_error(vol->sb, "Failed with error code %i.", -err);
> +trace_out:
> +	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err);
> 
> ntfs_sync_volume_dirty_state() always passes the same set_bits,
> clear_bits arguments, but the resulting dirty bit depends on
> NVolErrors(vol). As a result, setting and clearing VOLUME_IS_DIRTY can
> produce the same output.
> 
> How about storing the old and new volume flags under ni->mrec_lock?
> 
> --
> Thanks,
> Hyunchul Lee

Hi Hyunchul,

Thank you for the review. I'll incorporate your suggestions and fix the
issues reported by sashiko, and send out v5 shortly.

Thanks,
Dandan

