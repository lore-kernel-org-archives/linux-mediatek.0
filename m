Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B813606A339
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 11:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=znCcZ0lW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbUjKMo3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=; b=znCcZ0lWc9ifPK
	8bbNm4TZ7jaE8A5noI4U3iwzWUHXJfSPi8/yYPvRNbRMddjavZ39d0AH1H54bh3hCTHur/0bKMiwm
	X0/LqTTxH6FDdS7CbK89RfllRt2M+eqPJWvhIefCA3DWx6feYf368qD+U1EwxpRcb+B8WXoxUPviF
	EHLu6MfbDhQn2sq1PouGA041OWTOmwTDplWZCAuvHDu99MS00sz0Z6yoFGriVa1WIbYwc4KmVCoSz
	p94xTtNlLfUU7RRYrUqmr2cZHVYmCgd4PVL4smQzeYo626rZULPPmDq9TRwztK6Tj/CcbSrh6n181
	ZrMpmv/BcyaJVe3Xaidw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEmG-000000066Zz-0OwN;
	Sun, 20 Dec 2026 11:08:32 +0000
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEmD-000000066Ye-1zrb
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 11:08:30 +0000
Received: by mail-pj1-x102b.google.com with SMTP id 98e67ed59e1d1-3b9ad194012so497067a91.0
        for <linux-mediatek@lists.infradead.org>; Sun, 20 Dec 2026 03:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764908; x=1798369708; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=TbUjKMo3SwXOWeJtqQ/T/1sCjZwvAhRWnn7uy83Kodd9+PBDX2uc9bUIRRepmfcrvJ
         Yo4yQAcaSME/D7/A6XnB2/vieUVsT1x8tSN+1cRuNy6CNyEdraHa15AXZL4izqBkS29N
         dQ526C+6FU8d+Go7wW2HVL1BPsA5HTwOrt847qQRCSaQR9594k8Un+jJ6BV5uB1LLTpn
         mfikEVmvN2uCuAvsRWh8Vogc5GHkOJVNFSYeulUdVJlliwg8E+/Bg/dos3r7jzGBcFEY
         bas+ZP1z71tvFoZB0wR1PwFxuPuJcK01kT9WIeT7zh2kKMrH5ilOw2KFIIqRy32fuZv4
         Dlpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764908; x=1798369708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=Z+UxUqCxgaPN7trGJLlFzcBA+82fr0rW4KYG6nwL0zB210EUacq/gNKw+cDWXzkt29
         kpCEdvJordv7PLuBPod+nHDL9BW1Q6ER9nZ68h56fLGXDQv15iTVdj8yiP7m03Zzx9Dw
         a3STwPosIOpJ+wUdRUwiy4CHOey0E/7aQwGpRArM/OUO18C2bzIGbXghlTXIYyN1Qo6G
         5KLfy6ejBlyzc/B/A3D1/KVzTTItGw4+S782rbKRNBw9pdVZaLK7tZE9b5oq4PHANqWC
         jt0Q+ZQBzpWgptn6BQRzGLSSYnS7DEHtbdnAvuqQ9ECVae8P+qElsONSIa9ldbPBuDQ3
         NkeQ==
X-Forwarded-Encrypted: i=1; AL+hErG2Bx4IZAN2HrDi4c7yYW2wL1X4ubZYIfpkZ7S1kPVv63Bno42k3TMMqqo691IhJI20XnrSAvUc8FtutbsN+Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEvI3K7fAysMiChkevRtFb3TnsNCsdy8+yFq+r1d6T6Qo0DAtE8
	yfDJ/MBoeqtrwXOvtnuuHF0qcOLi5wKKVp423MYAMS4Efpy20Uj7D5e/8Ly1mA==
X-Gm-Gg: AZFdTZcCCfUfnRzmulYjoFrQfbGGCe3S4vIh2YtauCwGoB7EfM8mfo/W5GFiTJugdC8
	JbrkELjBlg3cEqLscN5KExa75EDXQ3lGDURUk3yLnLdmk/yLk9NMrZahKdTwuWuJ+wJD+l/dA5u
	My7mjKvPzBjaGaG8DpTtvfn4bMcZC7s1Ut07jfTA+Rb4uy2CZZ8C+j525ugg8lMeQYQrtcoymF5
	tes0qNjG0h2KpxpCShI4WO5kWZAfMchNtIu6ULXqO9ksqqaKuQ1C6z/eMORZ+2Ep7Lu9pIVcm05
	5DX7Q17q4gcC8sxLY77e0/kk7rl+nYYb7BeuKaj/UwD2Wv/bmhS57uiFvXOe0C2xA/ljv74SntV
	FFowWOnT0XD5puF+Ap1TPqc8L3NBv5w+DqDg9zbjmgph8JwOw+tQnmCILBD+PchILurqUs9p2C9
	5EQu6diha3jtRqqd2ZddpsoFGc7YXGBgkNR1MHbQmQ+cq9nJjQQC5O3cIh5dwmWw35i+CTWsnvg
	f74rpAEV6GN23jpCEv7RTuV3SFXoc3zXv7yCO3RqRK4joVpTnQw5q3BIA2CzcVSPyDOB2tLgpeu
	IbJBjYiQoxXXv2kQuCUel4FEzInDl14mzKSXpn/OMcDIW2FchHGBLyK7eY5YXQE=
X-Received: by 2002:a17:90a:2cf:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3b9b78bd12dmr2096696a91.0.1797764908563;
        Sun, 20 Dec 2026 03:08:28 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm3710154a91.10.2026.12.20.03.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:27 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com
Cc: tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org,
	hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:18 +0800
Message-ID: <20261220110818.47820-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
References: <20260921090808.336112-1-lgs201920130244@gmail.com> <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_030829_511745_6AC4C5A6 
X-CRM114-Status: GOOD (  10.73  )
X-Spam-Score: -1.8 (-)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

On Tue, Sep 29, 2026 at 04:26:54PM -0400, Nicolas Dufresne wrote:
> > @@ -569,6 +571,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
> >  {
> >  	struct mtk_vcodec_dec_dev *dev = platform_get_drvdata(pdev);
> >  
> > +	if (dev->vdec_pdata->is_subdev_supported)
> > +		of_platform_depopulate(&pdev->dev);
> > +
> >  	destroy_workqueue(dev->decode_workqueue);
> 
> This was first for a reason, please keep first.

Good point -- queued decode work can still access the child hardware
subdevices until decode_workqueue and core_workqueue are drained.

I have sent a v2 rebased onto current mainline (after commit
ceb6e96122e1) that keeps the destroy_workqueue() calls first:
- in mtk_vcodec_dec_remove(), of_platform_depopulate() now runs after
  the workqueues are destroyed and v4l2_device_unregister() completes,
  paired as the subdev branch alongside pm_runtime_disable();
- in err_reg_cont, of_platform_depopulate() now runs after
  destroy_workqueue(dev->decode_workqueue) as well.

Thanks for the review,
Guangshuo

