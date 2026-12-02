Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 750AA606A32F
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 19:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ApmYXfl+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw8Mxxjf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PZVDitPLXVvep7oAn3KFpIx/th8KivwJRX2Qm8juT7g=; b=ApmYXfl+jmf6cI4y4AZh7ctPOv
	sYeukbermn/PTsQkIv7BHr4ClD81pAPbzP9M8jkJA3AqTukgSn96iZ7j9bMXf8/bacKVLN5IOEkN6
	SCzTJVhtWNW4/3iF+QEwWNO0H+hlzzSMdkTuh78VkcLivzP1s2OMo/yIlMPtUgZkDH+I0JjkpvYn7
	PkhwALMPXjheZ/NyERzj+oovUXw7s5d58RUXrLo60ekASJQgdxuoyEbFEh55pw88d8rjgk/tk5Jio
	sSUBbk6UtMRlr829T25QzTzlFran4lpd+hc293ZaHS4s10zipO7f8cJg0uUx6rGkpyx1W5EIX4nvk
	CdeAEv5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYplh-0000000CbjZ-0RUo;
	Wed, 02 Dec 2026 19:13:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYplf-0000000Cbib-0U8l;
	Wed, 02 Dec 2026 19:13:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7831448FF;
	Wed,  2 Dec 2026 19:13:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796238805;
	b=cesNVZ05fFZ8P8GCJimSP3JgAZstAPoD26AymsKh2wmTyuacaOMGgBz6yrHlTaT2aQgr
	 O/218O7P5h92KaxcXymuHnb9UJo0VO8Uh3NxCKKb+1lCs8n/4hGQAaiK34GgC3jwC7lz6
	 FOq34ej8BoymdTGpXySOClEEDMzyuTqCRepMMjRgtujREFAoSkJmtpqoUQ+lnsJQjBqgO
	 NFJvVeJw2HUtOepSwqjGoJIaqvbaQOzACpFblGU9HwCBKGuDmwIFfFjk6+D7GTzQFKtAV
	 PAAwIWF3kwHm67A/bJ83MQA7VLW+LOapxUDrVEojPbtzFeyDWhcz+d/kumtg12xW+SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796238805;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PZVDitPLXVvep7oAn3KFpIx/th8KivwJRX2Qm8juT7g=;
	b=whZGVAzrFAzh2AZ3LZeWoxRE7X8nuuTA9tjRzJqqUvTzI9z3rmQsPda0LhoT3hnIuU4V
	 Itnh6n2VxxfHt25gIolAo973cB5DT/RhjRodfyz86OcUxmpZYnNf6HEOlQsciKwBg5SDZ
	 /AMtDLgVoUkoRMW3tYVSeI3BzZIhdDckm4OoCFHWinm4PR5An5mz8XbMuciGBh9OfRCpR
	 2orIRYVqhsn46lx86Th69olDiDqmeHI+aAUeHZcYrDHriYXQPuBK//LTC31EvhoEd/Jqv
	 STE1R09INFXal7uScBcLMVcfG2H8A1XY/cJswXiOMBSI58MkNpKjYc9YatvaoXKoDXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 391EC1F00896;
	Wed,  2 Dec 2026 19:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796238805;
	bh=PZVDitPLXVvep7oAn3KFpIx/th8KivwJRX2Qm8juT7g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cw8MxxjfomJgyQJqrYA49gSoaQzNdhvuJakLl/JOLYDw0WR3A6JQRlSq9KeapC4v7
	 qFNqWmTAffUc7SN/KyAvUhyeWZHUkZfDKrWxMStVzOMsrhVy02vv0g8umUCYWX6goi
	 4en3nGQfX0Csnct2JB9rvLlUvPZWKajSgyblp0deQqcFMMeJgH+69EC/A/sgqVfmj6
	 OOeyWHfAm/ZnaDyydBdFn+7CfJXwJ8Qck5qHzJYuqU2gJr1yxco4/Q3n1dDJd6ZG9Q
	 H8zSzwnQJp2KPO7E3ApE9rkvsvlVCAcQg9ipp38AbH7AnIc8mN7VAkzx08XPHqq85t
	 cq9l1LSfDOfLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86C934F5FC;
	Wed,  2 Dec 2026 19:13:21 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Subject: [PATCH 0/2] mmc: mtk-sd: Add support for MSDC on MT6797 SoC
Date: Wed, 02 Dec 2026 19:13:06 +0000
Message-Id: <20261202-mt6797-msdc-support-v1-0-1e78263a95c2@protonmail.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrB0wQTT2KsVFk4w6ghoysQji3
 Rvr5sG3eP8JQpFJ4FWcEOnLwtuaocoC3PRZR0L22aAr3ag8uKSm7VpcxDuUPYQtJqyMsZ2tnTJ
 eQ36GSAMf/+q7fyy7ncmlOwXX9QO2DkeldwAAAA==
X-Change-ID: 20261202-mt6797-msdc-support-088b9b4c18d2
To: Chaotian Jing <chaotian.jing@mediatek.com>, 
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796238801; l=882;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=uwprcOfqX+oCHQmHQPXP0cZtAicrFIXg5MXFQ4dOSGE=;
 b=quqY1H2lqpIh/Mkp9TGtYvck/zvGMHeYLPDCUA998GNjYijq8Lr2DuwgAcWosGxJEuh4kmTUt
 X2yZ/KnNwH1DMEi7r66zlTbMckBDNiE26o3X+iXXqs8ruO3Cm9im4E3
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series introduces required device tree compatible string
and platform data to support MSDC on the MT6797 SoC.

The associated device tree updates (adding MSDC nodes) will be submitted
in a later series that includes many fixups for the existing MT6797 device
tree.

This series has been tested on a 96boards Helio X20 development board.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
Ben Grisdale (2):
      dt-bindings: mmc: mtk-sd: Add MT6797 compatible
      mmc: mtk-sd: Add support for MT6797

 Documentation/devicetree/bindings/mmc/mtk-sd.yaml |  2 ++
 drivers/mmc/host/mtk-sd.c                         | 14 ++++++++++++++
 2 files changed, 16 insertions(+)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-mt6797-msdc-support-088b9b4c18d2

Best regards,
--  
Ben Grisdale <bengris32@protonmail.ch>



