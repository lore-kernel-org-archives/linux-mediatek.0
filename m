Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495A8606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dJ28y8Eq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmnWcrm+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=; b=dJ28y8EqgNJiMPdblU3bdVnca0
	5MsyxYvf5wos1eNE4gC8BNJbPPnnqZhPvRLffORUdmnJH6JDeAAEobuTo2UG5uos8tInrj8KTV11C
	hzzRs384HcToBTS49flSZGnhsrQXYf0Hk9/xfXTJ5f++e0peimQt/kRUZ9tWqZYjYDs6/m9eTB84G
	q0VMxxld5v+L1dVTwpq5INqj/zdEGpZohD3os8Sae9OM6po+eQtIoPEi8VgdlL9UYIz+XeTDP72f8
	ll4bckWA9BT/8ZEdYjQAT6xX9lMB+ckXRbLucTYi0e9bajtVQLl4d1LfzQ2mtYNhmN8TgjH9AY0Xn
	BVQiRqrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxkI-00000000OzQ-364A;
	Fri, 11 Dec 2026 10:20:58 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxkG-00000000Oz4-1rY2
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 10:20:57 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce14634f546so215389a12.2
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796984455; x=1797589255; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
        b=ZmnWcrm+QgwURUCXv2wGx14iDrm3j+T6uHokU/iv/HUCzhpCNBQYUNZKwLbn0A9FOE
         vVzObpSpvbgh04K23YzWlN5l3LrcVdJj4ZWr9ZbSpL4HHESiNc6VNkgDUejLffp0NqKK
         r86oADE1on4BuCDLgQ4+mHi9upt+QWcyDfZ+Hmu4qseaDxEkHC5Fyzksk66WD2MNrKCd
         1NDhB6gnNFWVymXHMqoUs3Tu4LdhtiSP3D7bB3BJKIp8dcU27KEGdmgpjX1XKjBpIIcp
         wqLHcHG0eZTvTMKj/qx+1Ozpq52Ftz3dnlmlqFlZ92v4tmWS7h3ff0XdHiZfXy0Nx3MA
         aYsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984455; x=1797589255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XScE0ppTkKSOJGE+pgTZ9HMvux/WvnNdBshwqyvy4GE=;
        b=bwjfRglHji/Nw/lq6Pu1bqRFMM2EXkeHs3J94ih14C9WME8ZwH1yiDT20A3W6CdAaF
         WUWMpizYUQWb4TFq0L/OjQe9czdeB06ujPGhY/akbkw8qs/lsBoTp/W25SWC1+vHpXL4
         dL3nmPT4YlwUkc5ONTpgZkfjCfoPpaVutk/kR9P5VNsYTGE2+NKqEw635yeQIYTM8bal
         zESpKDaSn4zaLdpq/iScF9LgEXu2Xaoavjt4TM0bTmJTYurETaxpqOCcRR9HyPbr1lcj
         vmh4H1nDmQRhz0LMVs5YuMHNt8eJcYzh86K6GXWBgcl6/AWa5vY5SAnkrP3UhDsulQAF
         kjEg==
X-Forwarded-Encrypted: i=1; AL+hErGg6tNQnV/F0w+ezhz6yU3sPLC8gX4W07tqoXR9nj++/6FDkC119+wgn1ORwu25jccJ/YNCdO9PksMsXWq9cg==@lists.infradead.org
X-Gm-Message-State: APuU4Z95xzCcvGUrU6dqFLfB6NoVqOx98GEP980jDID0GpUTg8b4o4Ga
	xVodBXT4y6n6nVWOfHdGbLmfAMZR9p7Ry2rZzXRrLeCd2QLOjYz0Y62A
X-Gm-Gg: AZFdTZfafbk9Ga5gaJQRgXJ8DW/IgC/RZgdSIQ/3hAfZuCKuvauUdxVg3x8ZiukNeIH
	ofU2ATa9jNb5CZL52lpotyISxwS3dL5bLuHL7z/MG3dCvll38Z9apiGVFR7zdwLdqVy7Q5WSKcb
	J13dSemYsYlKNTAw/CSV2blhgFb8qglpy9OaD0zTiIS2akMqGsc+aGTw3vaXLZIATsciGnNSTc4
	2RDbTCAHSjCMp8H4jcvsyzCVC0V55hyGPPUfyVYMdrQcgdpyDxAOZX/RdFu3ITwrc6TlQJKzScy
	AVZqCjwkHhnzpuvQ4QHgI3asOvzhKwruUF0EJSBxAMtYqsi66hOhf7U64LxA7O3otKcJpEDFo1U
	HV0e48pn/SkIZFlWOWPwD4XmLm/pzbwbB4NSJWTSmBn2DHOzA/Dzk81Ts6MOMD5viGudnHoxdq2
	OGSt1y4RG1HGgwsbDIYb9Mkn6IaXcvaIrutuylMN07Pf0k2qWtqnthrplUOLJ+FtHnjG01mEiyr
	4FR+Fks9P2jUAhpINvRRpHu+W8sTiSNorbWT2txB1uflTJSEBpzviFckVVL+TstiKkUHTl4AjgX
	NYb0MvhpBla9Ni0O1ASilCQxhLDUtNEKcVEMbC2eqFawKMK2
X-Received: by 2002:a05:6300:8b0f:b0:3fa:6965:fbd7 with SMTP id adf61e73a8af0-41f32d8d9e2mr2059599637.43.1796984455263;
        Fri, 11 Dec 2026 02:20:55 -0800 (PST)
Received: from HF-D-003377M.QUECTEL.COM ([162.128.108.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195be39e9sm1242471a12.1.2026.12.11.02.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:20:54 -0800 (PST)
From: Zexiong Xie <754660251xzx@gmail.com>
To: linux-mmc@vger.kernel.org
Cc: Ulf Hansson <ulfh@kernel.org>,
	Chaotian Jing <chaotian.jing@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zexiong Xie <754660251xzx@gmail.com>
Subject: [PATCH] mmc: mtk-sd: check SDCBUSY for R1b commands without CRC
Date: Fri, 11 Dec 2026 18:20:32 +0800
Message-Id: <20261211102032.139664-1-754660251xzx@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_022056_514777_E8CB6EB5 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_STARTS_WITH_NUMS,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msdc_cmd_is_ready() decides whether to wait for SDCBUSY by comparing
mmc_resp_type(cmd) with MMC_RSP_R1B.  Commands that expect an R1b
response while ignoring the CRC, such as the CMD12 and CMD48 issued by
mmc_cqe_recovery(), use MMC_RSP_R1B_NO_CRC instead.  That value does not
match the comparison, so the pre-command busy check is silently skipped
for them.

Test the MMC_RSP_BUSY flag instead, which covers both response types and
matches how other hosts identify commands with a busy period.

Signed-off-by: Zexiong Xie <754660251xzx@gmail.com>
---
 drivers/mmc/host/mtk-sd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index c9c6367..0999098 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -1443,8 +1443,8 @@ static inline bool msdc_cmd_is_ready(struct msdc_host *host,
 		return false;
 	}
 
-	if (mmc_resp_type(cmd) == MMC_RSP_R1B || cmd->data) {
-		/* R1B or with data, should check SDCBUSY */
+	if ((cmd->flags & MMC_RSP_BUSY) || cmd->data) {
+		/* R1b or with data, should check SDCBUSY */
 		ret = readl_poll_timeout_atomic(host->base + SDC_STS, val,
 						!(val & SDC_STS_SDCBUSY), 1, 20000);
 		if (ret) {
-- 
2.34.1


