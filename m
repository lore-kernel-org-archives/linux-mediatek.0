Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A76606A32E
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 03:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qrg823D0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7JqYwyeqo0FaS/uphXlwBWCWSPTkXQx5A7rZ+r9cMWc=; b=qrg823D0Jg3m0/
	mlSYnDdxnrGhKocU1JneMQm96r7kCinw/eonsPdKREWDtjjHcKmotrY4R3d1Pj1eTvmoaFZrBO8OW
	DvAxVWExuY1OcGx0zOBQLpC6t3xTiPQf5MY7d6WfRMyiBVEWk7fsTOjsVCcFgSlsYe44RGGnCeNyF
	+dCGllZKv8NuJKJ8XzXAJvAYU/PqgJBVtrV5861Vhfr12eCzwL17a5zym345NaLMQhy4qmsZwkfee
	F4bZGZrn1vcab5uqgfkWcp0hBo71EhAro6rDo21i558UgFhioQNNO8Q6Yu66H4Rt0Tw5PEpImtlg6
	kw+eoJ00K54JyOcElsjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVi8-00000001Y6T-16rv;
	Sun, 29 Nov 2026 03:36:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXVi6-00000001Y6E-1T3K;
	Sun, 29 Nov 2026 03:36:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7BF29601C8;
	Sun, 29 Nov 2026 03:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187351F00897;
	Sun, 29 Nov 2026 03:36:16 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 8941E1804B1; Sun, 29 Nov 2026 04:36:14 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rui Cao <i@udp0.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 stable@vger.kernel.org
In-Reply-To: <20261107-mt6360-charger-mivr-v1-1-ae6fcfb21bb9@udp0.com>
References: <20261107-mt6360-charger-mivr-v1-1-ae6fcfb21bb9@udp0.com>
Subject: Re: [PATCH] power: supply: mt6360_charger: Set the input voltage
 limit in CHG_CTRL6
Message-Id: <179592337454.342280.3187420619574184001.b4-ty@b4>
Date: Sun, 29 Nov 2026 04:36:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 07 Nov 2026 19:09:36 +0800, Rui Cao wrote:
> mt6360_charger_set_mivr() updates the MIVR field (bits 7:1) of
> CHG_CTRL3, but MIVR lives in CHG_CTRL6, where mt6360_charger_get_mivr()
> reads it and MediaTek's own MT6360 charger driver writes it. CHG_CTRL3
> holds the input current limit (AICR, bits 7:2) instead.
> 
> Writing input_voltage_limit therefore never changed the voltage limit
> and replaced the input current limit with the MIVR selector: 4.5 V, for
> example, set AICR to 250 mA.
> 
> [...]

Applied, thanks!

[1/1] power: supply: mt6360_charger: Set the input voltage limit in CHG_CTRL6
      commit: 0f281bc667fd465440be7fa67a448f62d717b3f4

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>


